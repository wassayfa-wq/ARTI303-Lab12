% --- ARTI 401 - Lab 12: Graphs (City Routes) ---

% Facts: undirected road connections between cities
edge('Dammam', 'Qatif').
edge('Qatif', 'Madinah').
edge('Madinah', 'Makkah').
edge('Madinah', 'Tabuk').
edge('Tabuk', 'Taif').
edge('Taif', 'Dammam').
edge('Dammam', 'Riyadh').
edge('Makkah', 'Riyadh').

% Helper for negation compatibility
not(Goal) :-
    \+ Goal.

% travel(From, To, Path): finds a path from 'From' to 'To'
travel(From, To, Path) :-
    path(From, To, [From], VisitedRev),
    reverse(VisitedRev, Path).

% Base case: reached destination
path(X, X, Visited, Visited).

% Recursive step: move to an adjacent unvisited city
path(From, To, Visited, Path) :-
    (   edge(From, Next)
    ;   edge(Next, From)
    ),
    not(member(Next, Visited)),
    path(Next, To, [Next|Visited], Path).
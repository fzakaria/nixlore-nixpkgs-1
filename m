From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pythonCatchConflictsHook` has exponential time complexity
Date: Sat, 20 Apr 2024 18:06:13 +0000
Message-ID: <305599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305599
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Since #287957, `pythonCatchConflictsHook` traverses all paths in the DAG[1] formed by `propagatedBuildInputs` using depth first search. This is fine if the graph is approximately a tree, but in the worst case with a highly connected graph visiting all paths has exponential time complexity.

Most packages in nixpkgs have tree-like dependency graphs, but in my [nix-ros-overlay](https://github.com/lopsided98/nix-ros-overlay) project, packages tends to have much more complicated dependency graphs. This is because this project attempts to automatically build thousands of packages that are designed to run on traditional Linux distributions where dependencies are implicitly propagated. Therefore, the only way to make this feasible is to make heavy use of `propagatedBuildInputs`.

The result is that packages that used to take only a few seconds to build now take spend several hours running `pythonCatchConflictsHook`.

[1]Not technically acyclic, but we don't follow loops

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build github:lopsided98/nix-ros-overlay#iron.urdfdom-py --override-input nixpkgs github:NixOS/nixpkgs/4cba8b53da471aea2ab2b0c1f30a81e7c451f4b6`
2. Observe that the build spends a very long time running `pythonCatchConflictsHook`

### Possible solutions

The simplest way to fix this is to keep track of visited paths, and only search each path once. This means that only one path to each package will be traversed, rather than all of the possible paths. This doesn't affect conflict detection, but will make the error output only print one out of possibly multiple dependency chains that lead to the conflicting package. If this is an acceptable solution, I have an implementation that I can submit as a PR.

If printing all the dependency chains is a hard requirement, a more complex solution could involve constructing a reversed graph in memory with edges from child->parent, then using that graph to find all possible dependency chains in the case that a conflict is actually found.

### Notify maintainers

@DavHau @phaer

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305599

From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: feature request for Haskell packages: `mark-unbroken.sh` script
Date: Sun, 03 Mar 2024 23:38:44 +0000
Message-ID: <293115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293115
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tldr: I want to quickly identify packages in `broken.yaml` which are not actually broken. I have found several, manually.

### Describe the bug
The [`mark-broken.sh` script](https://github.com/NixOS/nixpkgs/blob/77b55e785703774c1949131254f55e3d0cc5cfdf/maintainers/scripts/haskell/mark-broken.sh) pulls the latest failure results from Hydra, and adds these failures to [`broken.yaml`](https://github.com/NixOS/nixpkgs/blob/77b55e785703774c1949131254f55e3d0cc5cfdf/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml).

Do I understand correctly that packages are removed from `broken.yaml` only by manual editing? This makes sense for packages which require manual fixes to unbreak them.

Some broken packages like `semaphore-compat` were broken at some point, and then unbroken with no fixes necessary, because the fixes were already applied somewhere else in `nixpkgs`. This PR removed it from `broken.yaml`: https://github.com/NixOS/nixpkgs/pull/292963

A script to test each package in `broken.yaml` and unmark as broken would probably find some examples like `semaphore-compat` and reduce the maintainers' workload.


The script could:
- remove a package "FOO" from `broken.yaml`
- run `./maintainers/scripts/haskell/regenerate-hackage-packages.sh`
- run `nix build .#haskellPackages.FOO`
- if build succeeds, commit `haskellPackages.FOO: unbreak`
- else, reset the Git worktree
- proceed to next package in `broken.yaml`



Does Hydra also test broken packages? If yes, the script could pull the latest "unbroken" packages from Hydra.

Thanks


---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293115

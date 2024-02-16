From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.tikzplotlib
Date: Fri, 16 Feb 2024 15:17:40 +0000
Message-ID: <289305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289305
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `tikzplotlib` using this `flake.nix` and `nix develop .`:
```
 {
  description = "my project description";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem
      (system:
        let pkgs = nixpkgs.legacyPackages.${system}; in
        {
          devShells.default = pkgs.mkShell {
            buildInputs = with pkgs; [
              (python3.withPackages (ps: with ps; [matplotlib tikzplotlib]))
            ];
          };
        }
      );
}
```
(tested on rev a4d4fe8c5002202493e87ec8dbc91335ff55552c)

### Build log
```
$ nix develop .
error: builder for '/nix/store/4p8zvnnqm6lnlqxnhs30smyb5yz4s7fc-python3.11-tikzplotlib-0.10.1.drv' failed with exit code 1;
       last 10 log lines:
       >   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
       >   File "/build/source/src/tikzplotlib/__init__.py", line 5, in <module>
       >     from ._save import Flavors, get_tikz_code, save
       >   File "/build/source/src/tikzplotlib/_save.py", line 11, in <module>
       >     from . import _axes
       >   File "/build/source/src/tikzplotlib/_axes.py", line 3, in <module>
       >     from matplotlib.backends.backend_pgf import (
       > ImportError: cannot import name 'common_texification' from 'matplotlib.backends.backend_pgf' (/nix/store/sqrahcfiwwgf2i7517d5brdbgy91yngz-python3.11-matplotlib-3.8.2/lib/python3.11/site-packages/matplotlib/backends/backend_pgf.py)
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run 'nix log /nix/store/4p8zvnnqm6lnlqxnhs30smyb5yz4s7fc-python3.11-tikzplotlib-0.10.1.drv'.
error: 1 dependencies of derivation '/nix/store/7x8ssalc5w50wa3pxm1ckkd39h04qj21-python3-3.11.7-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5wxryg6sgd6vpvm4q1r13bj663g7m7h1-nix-shell-env.drv' failed to build

```
### Additional context

Not sure if the issue is from matplotlib or tikzplotlib…

### Notify maintainers

@doronbehar @lovek323 @veprbl

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289305

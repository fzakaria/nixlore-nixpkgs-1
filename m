From: "JuxGD" <JuxGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `lilv`: `lilvmm.hpp` not including `lilv.h`
Date: Fri, 15 Nov 2024 02:27:01 +0000
Message-ID: <356061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356061
X-GitHub-Login: JuxGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The `lilv` package seems not to be working for development properly. `lilvmm.hpp` isn't including `lilv.h`. VS Code says 'cannot open source file "lilv/lilv.h"'

This happens under a `shell.nix` and `flake.nix` (with `nix develop`), and `lilv`, `gcc` under `buildInputs` in `pkgs.mkShell`. If I change it to `#include <lilv-0/lilv/lilv.h>` instead, then VS Code tells me the problem's fixed, but I can't save it since it's read-only.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Install `lilv` (and `gcc`) to a shell environment
2. In a project, include `lilvmm.hpp`: `#include <lilv-0/lilv/lilvmm.hpp>`
3. Try to compile with `g++`
4. nope

## Expected behavior

It includes it :p

## Screenshots

![Screenshot_20241114_222438](https://github.com/user-attachments/assets/16bdb8ff-437c-455a-9c48-0683717cf52c) The error in VS Code
![Screenshot_20241114_230645](https://github.com/user-attachments/assets/22c582e3-ed17-4c7b-a14c-1b90eca95ecb)

## Additional context

`flake.nix`:
```
{
  description = "i like snowflakes";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
  let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
  in
  {
    devShells.${system}.default =
      pkgs.mkShell
        {
          buildInputs = [
            pkgs.gcc
            pkgs.lilv
          ];
        };
  };
}
```
## Metadata
``` 
- system: `"x86_64-linux"`
- host os: `Linux 6.6.60, NixOS, 24.11 (Vicuna), 24.11.20241109.76612b1`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.24.10`
- channels(root): `"nixos"`
- nixpkgs: `/nix/store/0sxsfzswhjck7f4sbsvznz285s4i7y64-source`
```
## Notify maintainers

> If in doubt, check `git blame` for whoever last touched something.

@emilazy

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356061

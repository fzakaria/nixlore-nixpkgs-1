From: "mruediger" <mruediger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ripasso-cursive: fix build by using vendored libgit2
Date: Sat, 12 Dec 2026 17:39:57 +0000
Message-ID: <601439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601439
X-GitHub-Login: mruediger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ripasso-cursive` fails to build since #537108 made `cargoSetupHook` export `LIBGIT2_NO_VENDOR=1`. ripasso-cursive 0.7.0 pins `libgit2-sys 0.17.0+1.8.1`, which only accepts libgit2 `>= 1.8.0, < 1.9.0`. `pkgs.libgit2` is 1.9.7, so the build script panics:
```
The environment variable `LIBGIT2_NO_VENDOR` has been set but no compatible system libgit2 could be found.
```
This PR re-exports `LIBGIT2_NO_VENDOR=0` in `preBuild` so libgit2-sys falls back to its bundled libgit2, as it did before #537108, mirroring the fix already applied to `amp` (#585462).

Tracking: #570939 (`ripasso-cursive` is listed there, unfixed).

Local workaround until this lands, e.g. in NixOS/Home Manager:
```nix
programs.password-store.package = pkgs.ripasso-cursive.overrideAttrs (old: {
  preBuild = (old.preBuild or "") + ''
    export LIBGIT2_NO_VENDOR=0
  '';
});
```
AI disclosure: Claude Code (Sonnet 5) diagnosed the failure and wrote the change and this description. I reviewed the change and the build/test results before submitting.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR.
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601439
base-commit: 6f3abe6bc7a94ef3a97a8da369d439f159b14dd3

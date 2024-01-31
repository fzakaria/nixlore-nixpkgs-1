From: "jsparkes" <jsparkes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sbcl-cffi-libffi
Date: Wed, 31 Jan 2024 10:41:31 +0000
Message-ID: <285251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285251
X-GitHub-Login: jsparkes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. given this lisp [flake](https://gist.github.com/jsparkes/6e12a9949dcb4dccadcfb6d6126aea1f)
2. nix develop

### Build log
```
error: builder for '/nix/store/xznzamch3kwc0d4m2gam83pry4yb1ham-sbcl-sbcl-cffi-libffi-20230618-git.drv' failed with exit code 1;
       last 10 log lines:
       >
       > SBCL is free software, provided as is, with absolutely no warranty.
       > It is mostly in the public domain; some portions are provided under
       > BSD-style licenses.  See the CREDITS and COPYING files in the
       > distribution for more information.
       > * #<PACKAGE "NIX-CL-USER">
       > * #<PACKAGE "NIX-CL-USER">
       > * T
       > * LOAD-SYSTEMS
       > * BUILD FAILED: Component "sbcl-cffi-libffi" not found
       For full logs, run 'nix-store -l /nix/store/xznzamch3kwc0d4m2gam83pry4yb1ham-sbcl-sbcl-cffi-libffi-20230618-git.drv'.
error: 1 dependencies of derivation '/nix/store/5xly27q6qhnmn83v3vhgg1fgnz03ghv0-sbcl-sdl2-ttf-20200925-git.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yrdypmxw1j7hmqy61dz0lmmkkmswalvr-nix-shell-env.drv' failed to build
```
### Additional context

I'm trying to make flake for lem, a version of emacs written in common lisp

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.133.1-microsoft-standard-WSL2, NixOS, 23.11 (Tapir), 23.11.3376.1b64fc128799`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-wsl"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285251

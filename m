From: "00prometheus" <00prometheus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cmakeMinimal
Date: Sun, 14 Apr 2024 12:06:27 +0000
Message-ID: <304011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304011
X-GitHub-Login: 00prometheus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

`$ nix-env -f '<nixpkgs>' -iA neovim-unwrapped`

### Build log
```
---------------------------------------------
Error when bootstrapping CMake:
Problem while running make
---------------------------------------------
Log of errors: /build/cmake-3.27.7/Bootstrap.cmk/cmake_bootstrap.log
---------------------------------------------
error: builder for '/nix/store/3i56mpxvwv6cff5gh0dw5g4gj34glvkj-cmake-minimal-3.27.7.drv' failed with exit code 9;
       last 10 log lines:
       > make: *** Waiting for unfinished jobs....
       > g++: fatal error: Killed signal terminated program cc1plus
       > compilation terminated.
       > make: *** [Makefile:80: cmComputeLinkInformation.o] Error 1
       > ---------------------------------------------
       > Error when bootstrapping CMake:
       > Problem while running make
       > ---------------------------------------------
       > Log of errors: /build/cmake-3.27.7/Bootstrap.cmk/cmake_bootstrap.log
       > ---------------------------------------------
       For full logs, run 'nix-store -l /nix/store/3i56mpxvwv6cff5gh0dw5g4gj34glvkj-cmake-minimal-3.27.7.drv'.
error: 1 dependencies of derivation '/nix/store/7dnmlifyq4j3csqwxqwd5xkqapb8ss9d-zstd-1.5.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lnizpi4184yzznra3zgm52axwrlnfqp3-curl-8.4.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x9cmyjnrnk3864ddfikz6rkq5b4wnpjv-libarchive-3.7.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0sibbikl18z6dxqdjvrzjgwdmk9br4ir-cmake-3.27.7.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-bison-3.8.2.drv-0/bison-3.8.2': Directory not empty
error (ignored): error: cannot unlink '/tmp/nix-build-gettext-0.21.1.drv-0/gettext-0.21.1/gettext-tools': Directory not empty
error: 1 dependencies of derivation '/nix/store/hifarhzhzy80x5fimby5m15ayzh4g5l7-luarocks-3.9.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lqz23g5slcn9m4qjknsllyzfy9mkwjpv-neovim-unwrapped-0.9.4.drv' failed to build
```
### Additional context

Building from source. My /etc/nixos/configuration.nix contains:
`nix.settings.substitute = false;`

### Notify maintainers

@NickCao

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.146.1-microsoft-standard-WSL2, NixOS, 23.11 (Tapir), 23.11.6272.51651a540816`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-wsl"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304011

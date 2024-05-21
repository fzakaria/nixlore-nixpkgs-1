From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FreeBSD Host System Support
Date: Tue, 21 May 2024 23:08:21 +0000
Message-ID: <313503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313503
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Can support for (x86_64)-freebsd be added to the nixpkgs flake? I see that [this file says it's broken](https://github.com/NixOS/nixpkgs/blob/dc1ec873b0feb18d57aabc5611528fca4820d9b2/lib/systems/flake-systems.nix), is that still the case after 2 years since the file was last updated?

### Steps to reproduce

`pkg install nix` on a freebsd host system

```sh
$ cat ~/.config/nix/nix.conf 
experimental-features = nix-command flakes ca-derivations repl-flake
warn-dirty = false
```

Try to install any package from nixpkgs:
```sh
$ nix run nixpkgs#btop
error: flake 'flake:nixpkgs' does not provide attribute 'apps.x86_64-freebsd.btop', 'packages.x86_64-freebsd.btop', 'legacyPackages.x86_64-freebsd.btop' or 'btop'
```

## Technical details

Attempting to git clone nixpkgs, adding x86_64-freebsd to flake-systems.nix and using --impure with unsupported systems allowed results in:
```
       … while evaluating derivation 'btop-1.3.2'
         whose name attribute is located at /nix/store/shjd89gdkvmmdb2ksg1ah6vhg1icw3za-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'nativeBuildInputs' of derivation 'btop-1.3.2'
         at /nix/store/shjd89gdkvmmdb2ksg1ah6vhg1icw3za-source/pkgs/stdenv/generic/make-derivation.nix:375:7:
          374|       depsBuildBuild              = elemAt (elemAt dependencies 0) 0;
          375|       nativeBuildInputs           = elemAt (elemAt dependencies 0) 1;
             |       ^
          376|       depsBuildTarget             = elemAt (elemAt dependencies 0) 2;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: function 'anonymous lambda' called without required argument 'runtimeShell'
       at /nix/store/shjd89gdkvmmdb2ksg1ah6vhg1icw3za-source/pkgs/build-support/cc-wrapper/default.nix:8:1:
            7|
            8| { name ? ""
             | ^
            9| , lib
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313503

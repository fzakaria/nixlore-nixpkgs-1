From: "rkaippully" <rkaippully@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Possible ghc-9.8.1 configuration error
Date: Sun, 31 Dec 2023 07:34:34 +0000
Message-ID: <277857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277857
X-GitHub-Login: rkaippully
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On e1fa12d4f6c6fe19ccb59cac54b5b3f25e160870, `ghc981.ghcWithPackages` seems to be broken.

### Steps To Reproduce
```
$ nix-shell -I nixpkgs=./. -p 'haskell.packages.ghc981.ghcWithPackages (p: [p.double-conversion])'
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'shell'
         whose name attribute is located at <redacted>/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'buildInputs' of derivation 'shell'

         at <redacted>/pkgs/stdenv/generic/make-derivation.nix:395:7:

          394|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          395|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          396|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       error: function 'anonymous lambda' called without required argument 'system-cxx-std-lib'

       at <redacted>/pkgs/development/haskell-modules/hackage-packages.nix:91530:6:

        91529|   "double-conversion" = callPackage
        91530|     ({ mkDerivation, base, bytestring, ghc-prim, HUnit
             |      ^
        91531|      , system-cxx-std-lib, test-framework, test-framework-hunit
```
### Additional context
I noticed that `pkgs/development/haskell-modules/configuration-ghc-<version>.nix` contains `system-cxx-std-lib = null;` for all versions except 9.8.x. Is that intentional or a bug?

### Notify maintainers
@NixOS/haskell

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.68, NixOS, 23.11 (Tapir), 23.11.2082.d02ffbbe834b`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277857

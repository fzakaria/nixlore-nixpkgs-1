From: "Xaver106" <Xaver106@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: input-remapper
Date: Sat, 28 Oct 2023 13:53:16 +0000
Message-ID: <263970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263970
X-GitHub-Login: Xaver106
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *nixpkgs#input-remapper*

### Build log

```console
[user@system:~]$ nix build nixpkgs#input-remapper
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'input-remapper-1.5.0'
         whose name attribute is located at /nix/store/d06la7vanhlivjv6jiyrb0cimpbl5a47-source/pkgs/stdenv/generic/make-derivation.nix:311:7

       … while evaluating attribute 'propagatedBuildInputs' of derivation 'input-remapper-1.5.0'

         at /nix/store/d06la7vanhlivjv6jiyrb0cimpbl5a47-source/pkgs/stdenv/generic/make-derivation.nix:365:7:

          364|       depsHostHostPropagated      = lib.elemAt (lib.elemAt propagatedDependencies 1) 0;
          365|       propagatedBuildInputs       = lib.elemAt (lib.elemAt propagatedDependencies 1) 1;
             |       ^
          366|       depsTargetTargetPropagated  = lib.elemAt (lib.elemAt propagatedDependencies 2) 0;

       error: pydbus-0.6.0 not supported for interpreter python3.11
```

### Additional context

Input-Remapper is also outdated, current version on nixos-unstable is 1.5.0, with latest version 2.0.1 [sezanzeb/input-remapper](https://github.com/sezanzeb/input-remapper)

### Notify maintainers
@LunNova 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.59, NixOS, 23.11 (Tapir), 23.11.20231026.63678e9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263970

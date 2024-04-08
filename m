From: "radupopa369" <radupopa369@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: slack
Date: Mon, 08 Apr 2024 16:18:42 +0000
Message-ID: <302610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302610
X-GitHub-Login: radupopa369
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Using  UTM, I created a VM and installed NIXOS 
Following instructions from here: https://wiki.nixos.org/wiki/Slack#NixOS
### Build log

```
nix-shell -p slack
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/rgaxzniii9fkzxzy4r3m83shhrjyf8z9-nixos-23.11.4516.e0da498ad77a/nixos/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'buildInputs' of derivation 'shell'

         at /nix/store/rgaxzniii9fkzxzy4r3m83shhrjyf8z9-nixos-23.11.4516.e0da498ad77a/nixos/pkgs/stdenv/generic/make-derivation.nix:395:7:

          394|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          395|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          396|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       error: slack does not support system: aarch64-linux```
```
### Additional context

NixOS is installed as a VM on MacBook M2
### Notify maintainers



### Metadata

```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.78, NixOS, 23.11 (Tapir), 23.11.4516.e0da498ad77a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302610

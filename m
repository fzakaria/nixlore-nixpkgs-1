From: "hugo-berendi" <hugo-berendi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: octodns: `octodns.withProviders` fails to build
Date: Sat, 12 Apr 2025 18:44:12 +0000
Message-ID: <398191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398191
X-GitHub-Login: hugo-berendi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Octodns' `.withProviders` uses `python3.withPackages` which throws the following error:
```
error: do not use python3 when building Python packages, use the generic python parameter instead
```
Changing `python3.withPackages` to `python.withPackages` lets octodns build normally again when using specific providers

### Steps to reproduce

1. add something like `pkgs.octodns.withProviders (ps: [pkgs.octodns-providers.cloudflare]);` to your installed packages
2. rebuild

### Expected behaviour

octodns should build normally with the specified provider included.

### Screenshots

_No response_

### Relevant log output

```console
error:
       … while evaluating 'strict' to select 'drvPath' on it
         at /builtin/derivation.nix:1:552:
       … while calling the 'derivationStrict' builtin
         at /builtin/derivation.nix:1:208:
       … while evaluating derivation 'octodns-sync'
         whose name attribute is located at /nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/pkgs/stdenv/generic/make-derivation.nix:438:13

       … while evaluating attribute 'paths' of derivation 'octodns-sync'
         at /nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/pkgs/build-support/trivial-builders/default.nix:622:11:
          621|           inherit preferLocalBuild allowSubstitutes;
          622|           paths = mapPaths (path: "${path}${stripPrefix}") paths;
             |           ^
          623|           passAsFile = [ "paths" ];

       … while calling anonymous lambda
         at /nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/pkgs/build-support/trivial-builders/default.nix:604:11:
          603|         map (
          604|           path:
             |           ^
          605|           if path == null then

       … from call site
         at /nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/pkgs/build-support/trivial-builders/default.nix:610:13:
          609|           else
          610|             f path
             |             ^
          611|         ) paths;

       … while calling anonymous lambda
         at /nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/pkgs/build-support/trivial-builders/default.nix:622:29:
          621|           inherit preferLocalBuild allowSubstitutes;
          622|           paths = mapPaths (path: "${path}${stripPrefix}") paths;
             |                             ^
          623|           passAsFile = [ "paths" ];

       … while calling the 'getAttr' builtin
         at /builtin/derivation.nix:1:500:
       … while calling the 'derivationStrict' builtin
         at /builtin/derivation.nix:1:208:
       … while evaluating derivation 'octodns-with-providers'
         whose name attribute is located at /nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/pkgs/stdenv/generic/make-derivation.nix:438:13

       … while evaluating attribute 'buildCommand' of derivation 'octodns-with-providers'
         at /nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … while evaluating 'python3' to select 'withPackages' on it
         at /nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/pkgs/tools/networking/octodns/default.nix:54:15:
           53|     let
           54|       pyEnv = python3.withPackages ps;
             |               ^
           55|     in

       … from call site
         at /nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/pkgs/tools/networking/octodns/default.nix:54:15:
           53|     let
           54|       pyEnv = python3.withPackages ps;
             |               ^
           55|     in

       … while calling anonymous lambda
         at /nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/pkgs/top-level/python-aliases.nix:28:10:
           27|     lib.mapAttrs (
           28|       n: alias: removeDistribute (removeRecurseForDerivations (checkInPkgs n alias))
             |          ^
           29|     ) aliases;

       … from call site
         at /nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/pkgs/top-level/python-aliases.nix:28:17:
           27|     lib.mapAttrs (
           28|       n: alias: removeDistribute (removeRecurseForDerivations (checkInPkgs n alias))
             |                 ^
           29|     ) aliases;

       … while calling 'removeDistribute'
         at /nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/pkgs/top-level/python-aliases.nix:17:22:
           16|   # sets from building on Hydra.
           17|   removeDistribute = alias: if lib.isDerivation alias then lib.dontDistribute alias else alias;
             |                      ^
           18|

       … while evaluating a branch condition
         at /nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/pkgs/top-level/python-aliases.nix:17:29:
           16|   # sets from building on Hydra.
           17|   removeDistribute = alias: if lib.isDerivation alias then lib.dontDistribute alias else alias;
             |                             ^
           18|

       … from call site
         at /nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/pkgs/top-level/python-aliases.nix:17:32:
           16|   # sets from building on Hydra.
           17|   removeDistribute = alias: if lib.isDerivation alias then lib.dontDistribute alias else alias;
             |                                ^
           18|

       … while calling 'isDerivation'
         at /nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/lib/attrsets.nix:1251:18:
         1250|   */
         1251|   isDerivation = value: value.type or null == "derivation";
             |                  ^
         1252|

       … while evaluating 'value' to select 'type' on it
         at /nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/lib/attrsets.nix:1251:25:
         1250|   */
         1251|   isDerivation = value: value.type or null == "derivation";
             |                         ^
         1252|

       … from call site
         at /nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/pkgs/top-level/python-aliases.nix:28:35:
           27|     lib.mapAttrs (
           28|       n: alias: removeDistribute (removeRecurseForDerivations (checkInPkgs n alias))
             |                                   ^
           29|     ) aliases;

       … while calling 'removeRecurseForDerivations'
         at /nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/pkgs/top-level/python-aliases.nix:9:5:
            8|   removeRecurseForDerivations =
            9|     alias:
             |     ^
           10|     if alias.recurseForDerivations or false then

       … while evaluating a branch condition
         at /nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/pkgs/top-level/python-aliases.nix:10:5:
            9|     alias:
           10|     if alias.recurseForDerivations or false then
             |     ^
           11|       lib.removeAttrs alias [ "recurseForDerivations" ]

       … while evaluating 'alias' to select 'recurseForDerivations' on it
         at /nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/pkgs/top-level/python-aliases.nix:10:8:
            9|     alias:
           10|     if alias.recurseForDerivations or false then
             |        ^
           11|       lib.removeAttrs alias [ "recurseForDerivations" ]

       … from call site
         at /nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/pkgs/top-level/python-aliases.nix:28:64:
           27|     lib.mapAttrs (
           28|       n: alias: removeDistribute (removeRecurseForDerivations (checkInPkgs n alias))
             |                                                                ^
           29|     ) aliases;

       … while calling 'checkInPkgs'
         at /nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/pkgs/top-level/python-aliases.nix:22:8:
           21|   checkInPkgs =
           22|     n: alias:
             |        ^
           23|     if builtins.hasAttr n super then throw "Alias ${n} is still in python-packages.nix" else alias;

       … caused by explicit throw
         at /nix/store/m7y9g8z15va6sd0h12zc3iw0acxn7463-source/pkgs/top-level/python-aliases.nix:47:13:
           46|   python2 = throw "do not use python2 when building Python packages, use the generic python parameter instead"; # do not remove
           47|   python3 = throw "do not use python3 when building Python packages, use the generic python parameter instead"; # do not remove
             |             ^
           48|   python39 = throw "do not use python39 when building Python packages, use the generic python parameter instead"; # do not remove

       error: do not use python3 when building Python packages, use the generic python parameter instead
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.11, NixOS, 25.05 (Warbler), 25.05.20250126.852ff1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/hugob/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/hugob/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/hugob/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/hugob/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/s45cr5pmmg81v1pms4la9ziq5w799afs-lix-2.91.1/share`
 - nixpkgs: `/nix/store/wshnc0kqk1qz7iffb1yqri8a5cy6v7w5-source`

### Notify maintainers

@anthonyroussel 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/398191

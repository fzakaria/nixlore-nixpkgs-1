From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: peazip
Date: Thu, 16 Jan 2025 11:34:02 +0000
Message-ID: <374281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374281
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

- nix eval .#peazip

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/277155497

### Relevant log output

```console
error:
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       … while calling the 'derivationStrict' builtin
         at «internal»:1:208:
       … while evaluating derivation 'peazip-10.2.0'
         whose name attribute is located at /home/perchun/dev/nixpkgs/master/pkgs/stdenv/generic/make-derivation.nix:375:7

       … while evaluating attribute 'installPhase' of derivation 'peazip-10.2.0'
         at /home/perchun/dev/nixpkgs/master/pkgs/by-name/pe/peazip/package.nix:68:3:
           67|
           68|   installPhase = ''
             |   ^
           69|     runHook preInstall

       … from call site
         at /home/perchun/dev/nixpkgs/master/pkgs/by-name/pe/peazip/package.nix:73:7:
           72|     wrapProgram $out/lib/peazip/peazip --prefix PATH : ${
           73|       lib.makeBinPath [
             |       ^
           74|         _7z

       … while calling 'makeSearchPathOutput'
         at /home/perchun/dev/nixpkgs/master/lib/strings.nix:548:5:
          547|     subDir:
          548|     pkgs: makeSearchPath subDir (map (lib.getOutput output) pkgs);
             |     ^
          549|

       … from call site
         at /home/perchun/dev/nixpkgs/master/lib/strings.nix:548:11:
          547|     subDir:
          548|     pkgs: makeSearchPath subDir (map (lib.getOutput output) pkgs);
             |           ^
          549|

       … while calling 'makeSearchPath'
         at /home/perchun/dev/nixpkgs/master/lib/strings.nix:506:5:
          505|     subDir:
          506|     paths:
             |     ^
          507|     concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));

       … while calling the 'concatStringsSep' builtin
         at /home/perchun/dev/nixpkgs/master/lib/strings.nix:507:5:
          506|     paths:
          507|     concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));
             |     ^
          508|

       … while calling anonymous lambda
         at /home/perchun/dev/nixpkgs/master/lib/strings.nix:507:32:
          506|     paths:
          507|     concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));
             |                                ^
          508|

       … in the condition of the assert statement
         at /home/perchun/dev/nixpkgs/master/lib/customisation.nix:399:15:
          398|             outPath =
          399|               assert condition;
             |               ^
          400|               drv.${outputName}.outPath;

       … while evaluating the attribute 'handled'
         at /home/perchun/dev/nixpkgs/master/pkgs/stdenv/generic/check-meta.nix:507:7:
          506|       # or, alternatively, just output a warning message.
          507|       handled =
             |       ^
          508|         (

       … from call site
         at /home/perchun/dev/nixpkgs/master/pkgs/stdenv/generic/check-meta.nix:511:13:
          510|           else if valid == "no" then (
          511|             handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; }
             |             ^
          512|           )

       … while calling 'handleEvalIssue'
         at /home/perchun/dev/nixpkgs/master/pkgs/stdenv/generic/check-meta.nix:269:38:
          268|
          269|   handleEvalIssue = { meta, attrs }: { reason , errormsg ? "" }:
             |                                      ^
          270|     let

       … caused by explicit throw
         at /home/perchun/dev/nixpkgs/master/pkgs/stdenv/generic/check-meta.nix:281:8:
          280|         else throw;
          281|     in handler msg;
             |        ^
          282|

       error: Package ‘archiver-3.5.1’ in /home/perchun/dev/nixpkgs/master/pkgs/by-name/ar/archiver/package.nix:31 is marked as insecure, refusing to evaluate.


       Known issues:
        - CVE-2024-0406
        - Package is unmaintained upstream
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.2-zen1, NixOS, 25.05 (Warbler), 25.05.20250113.9abb87b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.0-dev-pre20250114-acbb3cf
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/perchun/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/perchun/.nix-profile/etc/xdg/nix/nix.conf:/home/perchun/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/perchun/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/perchun/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/gv5fq1d1f94137nm0rd72kbd8b1fblw4-lix-2.92.0-dev-pre20250114-acbb3cf/share`
 - nixpkgs: `/etc/nix/path/nixpkgs`

### Notify maintainers

@auroraanna

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/374281

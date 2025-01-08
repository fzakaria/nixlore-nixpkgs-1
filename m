From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `pkgsi686Linux.pre-commit`
Date: Wed, 08 Jan 2025 12:59:55 +0000
Message-ID: <372126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372126
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. Make sure that you have a local clone of the Nixpkgs repo.

2. Change directory into your clone of the Nixpkgs repo by running this command:

    ```
    cd <path-to-nixpkgs-repo>
    ```
3. Try to build `pkgsi686Linux.pre-commit` by running this command:

    ```
    nix-build -A pkgsi686Linux.pre-commit
    ```
## Build log

Build Log
```
error:
       … while evaluating the attribute 'drvPath'
         at /home/jayman/Documents/Home/VC/Git/Partially mine/nixpkgs/master/lib/customisation.nix:416:7:
          415|     // {
          416|       drvPath =
             |       ^
          417|         assert condition;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'pre-commit-4.0.1'
         whose name attribute is located at /home/jayman/Documents/Home/VC/Git/Partially mine/nixpkgs/master/pkgs/stdenv/generic/make-derivation.nix:375:7

       … while evaluating attribute 'preCheck' of derivation 'pre-commit-4.0.1'
         at /home/jayman/Documents/Home/VC/Git/Partially mine/nixpkgs/master/pkgs/by-name/pr/pre-commit/package.nix:85:3:
           84|
           85|   preCheck =
             |   ^
           86|     lib.optionalString (!(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64)) ''

       … in the condition of the assert statement
         at /home/jayman/Documents/Home/VC/Git/Partially mine/nixpkgs/master/lib/customisation.nix:420:9:
          419|       outPath =
          420|         assert condition;
             |         ^
          421|         drv.outPath;

       … while evaluating the attribute 'handled'
         at /home/jayman/Documents/Home/VC/Git/Partially mine/nixpkgs/master/pkgs/stdenv/generic/check-meta.nix:507:7:
          506|       # or, alternatively, just output a warning message.
          507|       handled =
             |       ^
          508|         (

       … from call site
         at /home/jayman/Documents/Home/VC/Git/Partially mine/nixpkgs/master/pkgs/stdenv/generic/check-meta.nix:511:13:
          510|           else if valid == "no" then (
          511|             handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; }
             |             ^
          512|           )

       … while calling 'handleEvalIssue'
         at /home/jayman/Documents/Home/VC/Git/Partially mine/nixpkgs/master/pkgs/stdenv/generic/check-meta.nix:269:38:
          268|
          269|   handleEvalIssue = { meta, attrs }: { reason , errormsg ? "" }:
             |                                      ^
          270|     let

       … while calling the 'throw' builtin
         at /home/jayman/Documents/Home/VC/Git/Partially mine/nixpkgs/master/pkgs/stdenv/generic/check-meta.nix:281:8:
          280|         else throw;
          281|     in handler msg;
             |        ^
          282|

       error: Package ‘dotnet-sdk-wrapped-8.0.404’ in /home/jayman/Documents/Home/VC/Git/Partially mine/nixpkgs/master/pkgs/development/compilers/dotnet/wrapper.nix:28 is not available on the requested hostPlatform:
         hostPlatform.config = "i686-unknown-linux-gnu"
         package.meta.platforms = [
           "x86_64-darwin"
           "aarch64-darwin"
           "aarch64-linux"
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
```
## Additional context

[The `pre-commit` package tries to work around the fact that `dotnet-sdk` is not available on `i686-linux`](https://github.com/NixOS/nixpkgs/blob/d94395b828b121f8c56f527b17d7f8655f4a5cd7/pkgs/by-name/pr/pre-commit/package.nix#L67-L68), but the work around is apparently not enough, and Nix still tries to build `pkgsi686Linux.dotnet-sdk` as a dependency of `pkgsi686Linux.pre-commit`.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.8, NixOS, 24.11 (Vicuna), 24.11.712512.3f0a8ac25fb6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@borisbabic

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372126

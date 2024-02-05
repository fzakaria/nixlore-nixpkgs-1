From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Mon, 05 Feb 2024 09:29:51 +0000
Message-ID: <269551.c1926555865@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1926555865
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or, generalize the `isx86` check into some kind of tryEval magic to figure out if the 32-bit platform is actually supported?

for reference:

```
$ nix repl --system aarch64-linux
nix-repl> pkgsi686Linux
error:
       … while evaluating the attribute 'pkgsi686Linux'

         at /home/yuka/proj/nixpkgs/pkgs/top-level/stage.nix:222:5:

          221|     # Used by wine, firefox with debugging version of Flash, ...
          222|     pkgsi686Linux = if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86 then nixpkgsFun {
             |     ^
          223|       overlays = [ (self': super': {

       … while calling the 'throw' builtin

         at /home/yuka/proj/nixpkgs/pkgs/top-level/stage.nix:232:12:

          231|       };
          232|     } else throw "i686 Linux package set can only be used with the x86 family.";
             |            ^
          233|

       error: i686 Linux package set can only be used with the x86 family.

nix-repl> 
```

```
$ nix repl --system x86_64-linux
nix-repl> pkgsMusl.pkgsi686Linux 
error:
       … while evaluating the attribute 'pkgsi686Linux'

         at /home/yuka/proj/nixpkgs/pkgs/top-level/stage.nix:222:5:

          221|     # Used by wine, firefox with debugging version of Flash, ...
          222|     pkgsi686Linux = if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86 then nixpkgsFun {
             |     ^
          223|       overlays = [ (self': super': {

       … while evaluating a branch condition

         at /home/yuka/proj/nixpkgs/pkgs/stdenv/booter.nix:99:7:

           98|     thisStage =
           99|       if args.__raw or false
             |       ^
          100|       then args'

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: unsupported platform for the pure Linux stdenv

nix-repl>

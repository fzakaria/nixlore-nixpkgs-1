From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: support FreeBSD
Date: Fri, 19 Jul 2024 17:08:29 +0000
Message-ID: <328477.c2239698495@nixpkgs.nixlore.dev>
In-Reply-To: <328477@nixpkgs.nixlore.dev>
References: <328477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328477#issuecomment-2239698495
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this only work with native compilation?

This fails for me so far:
```
nix-build -A pkgsCross.x86_64-freebsd.go
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'go-x86_64-unknown-freebsd-1.22.5'
         whose name attribute is located at /home/joerg/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:334:7

       … while evaluating attribute 'CC_FOR_TARGET' of derivation 'go-x86_64-unknown-freebsd-1.22.5'
         at /home/joerg/git/nixpkgs/pkgs/development/compilers/go/1.22.nix:104:3:
          103|   # to be different from CC/CXX
          104|   CC_FOR_TARGET =
             |   ^
          105|     if isCross then

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: infinite recursion encountered
       at /home/joerg/git/nixpkgs/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix:85:27:
           84|     // lib.optionalAttrs stdenv'.isDarwin { MKRELRO = "no"; }
           85|     // lib.optionalAttrs (stdenv'.cc.isClang or false) {
             |                           ^
           86|       HAVE_LLVM = lib.versions.major (lib.getVersion stdenv'.cc.cc);
┏━ 1 Errors:
┃ error:
┃        … while calling the 'derivationStrict' builtin
┃          at <nix/derivation-internal.nix>:9:12:
┃             8|
┃             9|   strict = derivationStrict drvAttrs;
┃              |            ^
┃            10|
┃
┃        … while evaluating derivation 'go-x86_64-unknown-freebsd-1.22.5'
┃          whose name attribute is located at /home/joerg/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:334:7
┃
┃        … while evaluating attribute 'CC_FOR_TARGET' of derivation 'go-x86_64-unknown-freebsd-1.22.5'
┃          at /home/joerg/git/nixpkgs/pkgs/development/compilers/go/1.22.nix:104:3:
┃           103|   # to be different from CC/CXX
┃           104|   CC_FOR_TARGET =
┃              |   ^
┃           105|     if isCross then
┃
┃        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
┃
┃        error: infinite recursion encountered
┃        at /home/joerg/git/nixpkgs/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix:85:27:
┃            84|     // lib.optionalAttrs stdenv'.isDarwin { MKRELRO = "no"; }
┃            85|     // lib.optionalAttrs (stdenv'.cc.isClang or false) {
┃              |                           ^
┃            86|       HAVE_LLVM = lib.versions.major (lib.getVersion stdenv'.cc.cc);
┣━━━
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 19:06:55 after 0s

```

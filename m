From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler-rt: Use FreeBSD headers during noLibc build
Date: Mon, 23 Sep 2024 09:35:26 +0000
Message-ID: <335703.c2367689833@nixpkgs.nixlore.dev>
In-Reply-To: <335703@nixpkgs.nixlore.dev>
References: <335703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335703#issuecomment-2367689833
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mhm if I am on the commit it's fine, but git bisect leads me here.
```
% nix-build -A pkgsCross.x86_64-freebsd.go
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'go-x86_64-unknown-freebsd-1.22.7'
         whose name attribute is located at /home/joerg/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'CC_FOR_TARGET' of derivation 'go-x86_64-unknown-freebsd-1.22.7'
         at /home/joerg/git/nixpkgs/pkgs/development/compilers/go/1.22.nix:103:3:
          102|   # to be different from CC/CXX
          103|   CC_FOR_TARGET =
             |   ^
          104|     if isCross then

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: infinite recursion encountered
┏━ 1 Errors: 
┃ error:
┃        … while calling the 'derivationStrict' builtin
┃          at <nix/derivation-internal.nix>:34:12:
┃            33|
┃            34|   strict = derivationStrict drvAttrs;
┃              |            ^
┃            35|
┃ 
┃        … while evaluating derivation 'go-x86_64-unknown-freebsd-1.22.7'
┃          whose name attribute is located at /home/joerg/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:336:7
┃ 
┃        … while evaluating attribute 'CC_FOR_TARGET' of derivation 'go-x86_64-unknown-freebsd-1.22.7'
┃          at /home/joerg/git/nixpkgs/pkgs/development/compilers/go/1.22.nix:103:3:
┃           102|   # to be different from CC/CXX
┃           103|   CC_FOR_TARGET =
┃              |   ^
┃           104|     if isCross then
┃ 
┃        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
┃ 
┃        error: infinite recursion encountered
┣━━━                                                            
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 11:34:33 after 1s
```

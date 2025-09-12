From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.libc: fix infinite recursion
Date: Fri, 12 Sep 2025 02:47:55 +0000
Message-ID: <375330.rc2342806497@nixpkgs.nixlore.dev>
In-Reply-To: <375330.rc2342788427@nixpkgs.nixlore.dev>
References: <375330@nixpkgs.nixlore.dev> <375330.rc2342788427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375330#discussion_r2342806497
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -385,6 +385,10 @@ let
>            "x86_64-linux"
>            "aarch64-linux"
>          ];
> +        pkgsLLVMLibc.stdenv = [

Sorry, meant to include this in the previous comment.
```
$ nix-build -A pkgsLLVMLibc.stdenv
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'stdenv-linux'
         whose name attribute is located at /home/zowoq/nixpkgs/pkgs/stdenv/generic/default.nix:105:17

       … while evaluating attribute 'defaultNativeBuildInputs' of derivation 'stdenv-linux'
         at /home/zowoq/nixpkgs/pkgs/stdenv/generic/default.nix:151:11:
          150|           shell
          151|           defaultNativeBuildInputs
             |           ^
          152|           defaultBuildInputs

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: infinite recursion encountered
       at /home/zowoq/nixpkgs/pkgs/top-level/all-packages.nix:7718:29:
         7717|         stdenv = if (!stdenv.cc.isGNU) then gccStdenv else stdenv;
         7718|         withLinuxHeaders = !stdenv.cc.isGNU;
             |                             ^
         7719|         allLocales = false;

```

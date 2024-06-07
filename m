From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Fri, 07 Jun 2024 02:47:11 +0000
Message-ID: <317772.rc1630561488@nixpkgs.nixlore.dev>
In-Reply-To: <317772.rc1630468833@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev> <317772.rc1630468833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#discussion_r1630561488
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-lib.nix b/pkgs/top-level/release-lib.nix
> @@ -33,7 +34,7 @@ let
>      systems
>      ;
>  
> -  pkgs = packageSet (recursiveUpdate { system = "x86_64-linux"; config.allowUnsupportedSystem = true; } nixpkgsArgs);
> +  pkgs = packageSet (recursiveUpdate { inherit system; config.allowUnsupportedSystem = true; } nixpkgsArgs);

I would get this with `nix flake check`:
```
error:
       … while checking flake output 'checks'

         at /nix/store/nryiv97qvy45sm4pxr0kz42rkq74bd42-source/flake.nix:46:7:

           45|
           46|       checks.x86_64-linux = {
             |       ^
           47|         tarball = jobs.tarball;

       … while checking the derivation 'checks.x86_64-linux.tarball'

         at /nix/store/nryiv97qvy45sm4pxr0kz42rkq74bd42-source/flake.nix:47:9:

           46|       checks.x86_64-linux = {
           47|         tarball = jobs.tarball;
             |         ^
           48|         # Test that ensures that the nixosSystem function can accept a lib argument

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'currentSystem' missing

       at /nix/store/nryiv97qvy45sm4pxr0kz42rkq74bd42-source/pkgs/top-level/impure.nix:17:43:

           16|   # (build, in GNU Autotools parlance) platform.
           17|   localSystem ? { system = args.system or builtins.currentSystem; }
             |                                           ^
           18|
```

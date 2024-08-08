From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: pass thru pkgs when available
Date: Thu, 08 Aug 2024 18:36:23 +0000
Message-ID: <331873.rc1710075854@nixpkgs.nixlore.dev>
In-Reply-To: <331873.rc1709932019@nixpkgs.nixlore.dev>
References: <331873@nixpkgs.nixlore.dev> <331873.rc1709932019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331873#discussion_r1710075854
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
> @@ -42,7 +42,7 @@ let
>  
>    iso =
>      (import ../lib/eval-config.nix {
> -      inherit system;
> +      inherit system pkgs;
>        modules = [

Removing system causes this:
```
       error: The option `nixpkgs.system' does not exist. Definition values:
       - In `/nix/store/fqjbkkwvb4h14bb4vl9pb28pja11bpcv-source/nixos/lib/eval-config.nix':
           {
             _type = "override";
             content = "aarch64-linux";
             priority = 1000;
           }
```

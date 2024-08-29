From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 2
Date: Thu, 29 Aug 2024 22:53:49 +0000
Message-ID: <335618.rc1737355232@nixpkgs.nixlore.dev>
In-Reply-To: <335618.patch.e1e8351aaa27@nixpkgs.nixlore.dev>
References: <335618@nixpkgs.nixlore.dev> <335618.patch.e1e8351aaa27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335618#discussion_r1737355232
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/network/ath-user-regd.nix b/nixos/modules/hardware/network/ath-user-regd.nix
> @@ -1,29 +1,27 @@
>  { config, lib, pkgs, ... }:
> -
> -with lib;
>  let
>    kernelVersion = config.boot.kernelPackages.kernel.version;
>    linuxKernelMinVersion = "5.8";
> -  kernelPatch = pkgs.kernelPatches.ath_regd_optional // {
> +  kernelPatch = pkgs.kernelPatches.ath_regd_lib.optional // {

revert

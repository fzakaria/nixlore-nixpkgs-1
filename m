From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Make latestCompatibleLinuxPackages always point at a vanilla kernel
Date: Mon, 16 Sep 2024 13:57:47 +0000
Message-ID: <342176.rc1761217311@nixpkgs.nixlore.dev>
In-Reply-To: <342176.patch.af2e61e0a172@nixpkgs.nixlore.dev>
References: <342176@nixpkgs.nixlore.dev> <342176.patch.af2e61e0a172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342176#discussion_r1761217311
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -200,8 +200,8 @@ let
>      outputs = [ "out" ] ++ optionals buildUser [ "dev" ];
>  
>      passthru = {
> -      inherit enableMail kernelModuleAttribute;
> -      latestCompatibleLinuxPackages = lib.pipe linuxKernel.packages [
> +      inherit enableMail kernelModuleAttribute kernelCompatible;
> +      latestCompatibleLinuxPackages = lib.pipe linuxKernel.vanillaPackages [

This is great, I had no idea it existed.

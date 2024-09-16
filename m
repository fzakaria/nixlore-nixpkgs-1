From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Make latestCompatibleLinuxPackages always point at a vanilla kernel
Date: Mon, 16 Sep 2024 14:26:51 +0000
Message-ID: <342176.rc1761271455@nixpkgs.nixlore.dev>
In-Reply-To: <342176.rc1761217504@nixpkgs.nixlore.dev>
References: <342176@nixpkgs.nixlore.dev> <342176.rc1761217504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342176#discussion_r1761271455
X-GitHub-Login: SuperSandro2000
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

see PR description

https://github.com/NixOS/nixpkgs/pull/342176#:~:text=This%20also%20exposes%20the%20kernelCompatible%20function%20so%20that%20someone%20could%20find%20the%20best%20linux_rt%20if%20they%20wanted%20to.

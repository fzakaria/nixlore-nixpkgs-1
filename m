From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfs: dynamically determine latestCompatibleLinuxPackages
Date: Mon, 16 Sep 2024 14:24:52 +0000
Message-ID: <337933.rc1761267861@nixpkgs.nixlore.dev>
In-Reply-To: <337933.rc1735311911@nixpkgs.nixlore.dev>
References: <337933@nixpkgs.nixlore.dev> <337933.rc1735311911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337933#discussion_r1761267861
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -199,7 +198,13 @@ let
>      outputs = [ "out" ] ++ optionals buildUser [ "dev" ];
>  
>      passthru = {
> -      inherit enableMail latestCompatibleLinuxPackages kernelModuleAttribute;
> +      inherit enableMail kernelModuleAttribute;
> +      latestCompatibleLinuxPackages = lib.pipe linuxKernel.packages [
> +        builtins.attrValues
> +        (builtins.filter (kPkgs: (builtins.tryEval kPkgs).success && kPkgs ? kernel && kPkgs.kernel.passthru.isVanilla && kernelCompatible kPkgs.kernel))

There is. If you are using ``placeholder "out"``, then using pkg.value it will get the ``out`` of that package. If you are using pkg.passthru.value then you get the ``out`` of the current package.

So using pkg.passthru.value could be wrong in some cases.

From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfs: dynamically determine latestCompatibleLinuxPackages
Date: Wed, 28 Aug 2024 21:48:51 +0000
Message-ID: <337933.rc1735327699@nixpkgs.nixlore.dev>
In-Reply-To: <337933.rc1735311911@nixpkgs.nixlore.dev>
References: <337933@nixpkgs.nixlore.dev> <337933.rc1735311911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337933#discussion_r1735327699
X-GitHub-Login: amarshall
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

Not that I’m aware of, no. Personally I typically use the former as it seems more obvious to me as that’s how the attribute is defined. (There’s definitely a difference in *defining* on passthru vs. not in the derivation, though).

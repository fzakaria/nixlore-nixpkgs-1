From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfs: dynamically determine latestCompatibleLinuxPackages
Date: Mon, 16 Sep 2024 15:06:22 +0000
Message-ID: <337933.rc1761340761@nixpkgs.nixlore.dev>
In-Reply-To: <337933.rc1735311911@nixpkgs.nixlore.dev>
References: <337933@nixpkgs.nixlore.dev> <337933.rc1735311911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337933#discussion_r1761340761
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

Could you give a concrete example to illustrate what you’re describing? I tried adding `passthru.foo = placeholder "out"` to a random drv, and both `mypkg.foo` & `mypkg.passthru.foo` gave equivalent results (as did setting `foo` directly rather than on passthru).

From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gccNGPackages: init
Date: Sat, 12 Jul 2025 07:48:00 +0000
Message-ID: <414299.rc2202420008@nixpkgs.nixlore.dev>
In-Reply-To: <414299.patch.e51bc1ab23bb@nixpkgs.nixlore.dev>
References: <414299@nixpkgs.nixlore.dev> <414299.patch.e51bc1ab23bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414299#discussion_r2202420008
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
> @@ -0,0 +1,249 @@
> [...]
> +  buildGccPackages,
> +  targetPackages,
> +  libc,
> +  bintools,
> +}:
> +let
> +  inherit (stdenv) targetPlatform hostPlatform;
> +  targetPrefix = lib.optionalString (targetPlatform != hostPlatform) "${targetPlatform.config}-";

@RossComputerGuy A bit late to the party, but in https://github.com/NixOS/nixpkgs/pull/389469 I fixed a somewhat obscure cross-compilation bug by using `lib.systems.equals` consistently everywhere for gcc, but in this ng version some direct equality checks are present again. I think it would be good to keep things consistent from the start. I can make PR for this, but maybe it's easier if you do it while you're still fixing things?

From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gccNGPackages: init
Date: Tue, 15 Jul 2025 16:56:53 +0000
Message-ID: <414299.rc2208035577@nixpkgs.nixlore.dev>
In-Reply-To: <414299.rc2202420008@nixpkgs.nixlore.dev>
References: <414299@nixpkgs.nixlore.dev> <414299.rc2202420008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414299#discussion_r2208035577
X-GitHub-Login: RossComputerGuy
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

I don't think this is something we can change without messing with the CC wrapper and stdenv. When you use `pkgsLLVM` or any of the variants, you create a cross environment. This usage is simple enough it won't create issues.

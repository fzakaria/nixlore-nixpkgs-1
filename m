From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/release.nix: enable pkgsLLVM
Date: Wed, 27 Nov 2024 22:30:21 +0000
Message-ID: <330567.rc1861307355@nixpkgs.nixlore.dev>
In-Reply-To: <330567.patch.d3a26a4a6a9a@nixpkgs.nixlore.dev>
References: <330567@nixpkgs.nixlore.dev> <330567.patch.d3a26a4a6a9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330567#discussion_r1861307355
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -339,7 +342,7 @@ let
>        idrisPackages = packagePlatforms pkgs.idrisPackages;
>        agdaPackages = packagePlatforms pkgs.agdaPackages;
>  
> -      pkgsLLVM.stdenv = [ "x86_64-linux" "aarch64-linux" ];
> +      pkgsLLVM = packagePlatformsExclude [ "aarch64-darwin" "x86_64-darwin" ] pkgs.pkgsLLVM;

Wouldn't this be super expensive on Hydra because it builds _all_ packages for LLVM?

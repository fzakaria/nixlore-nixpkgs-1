From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/release.nix: enable pkgsLLVM
Date: Sat, 21 Dec 2024 19:36:38 +0000
Message-ID: <330567.rc1894677222@nixpkgs.nixlore.dev>
In-Reply-To: <330567.rc1861307355@nixpkgs.nixlore.dev>
References: <330567@nixpkgs.nixlore.dev> <330567.rc1861307355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330567#discussion_r1894677222
X-GitHub-Login: wolfgangwalther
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

Yeah, I thought about that, too - but that really feels like the wrong layer to solve this at. We should probably just decouple ci/eval and hydra a bit more?

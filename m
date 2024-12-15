From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/release.nix: enable pkgsLLVM
Date: Sun, 15 Dec 2024 20:25:51 +0000
Message-ID: <330567.rc1885846144@nixpkgs.nixlore.dev>
In-Reply-To: <330567.rc1861307355@nixpkgs.nixlore.dev>
References: <330567@nixpkgs.nixlore.dev> <330567.rc1861307355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330567#discussion_r1885846144
X-GitHub-Login: RossComputerGuy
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

Yeah, that's why I'm thinking of just disabling it for Hydra. Do we have an existing way to do so?

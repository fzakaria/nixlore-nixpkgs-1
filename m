From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nh: coerce flake option to string
Date: Thu, 18 Apr 2024 08:14:07 +0000
Message-ID: <305004.rc1570230443@nixpkgs.nixlore.dev>
In-Reply-To: <305004.patch.d3b627a443f4@nixpkgs.nixlore.dev>
References: <305004@nixpkgs.nixlore.dev> <305004.patch.d3b627a443f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305004#discussion_r1570230443
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
> @@ -15,7 +15,7 @@ in
>      package = lib.mkPackageOption pkgs "nh" { };
>  
>      flake = lib.mkOption {
> -      type = lib.types.nullOr lib.types.path;
> +      type = with lib.types; nullOr (either path str);

Please correct me if this is not a right way to write such type. I am still pretty new to Nix

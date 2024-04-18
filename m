From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nh: coerce flake option to string
Date: Thu, 18 Apr 2024 10:18:40 +0000
Message-ID: <305004.rc1570434580@nixpkgs.nixlore.dev>
In-Reply-To: <305004.rc1570230443@nixpkgs.nixlore.dev>
References: <305004@nixpkgs.nixlore.dev> <305004.rc1570230443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305004#discussion_r1570434580
X-GitHub-Login: eclairevoyant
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

Actually the `path` type already permits strings:
https://github.com/NixOS/nixpkgs/blob/2cf972b6039f6cec292b018c434719ff73bddbd2/lib/types.nix#L535

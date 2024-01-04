From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jellyfin: add directory options
Date: Thu, 04 Jan 2024 19:50:05 +0000
Message-ID: <277220.rc1442185487@nixpkgs.nixlore.dev>
In-Reply-To: <277220.rc1439908903@nixpkgs.nixlore.dev>
References: <277220@nixpkgs.nixlore.dev> <277220.rc1439908903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277220#discussion_r1442185487
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -1,33 +1,70 @@
> [...]
>  
> -with lib;
> -
>  let
> +  inherit (lib.modules) mkIf;
> +  inherit (lib.meta) getExe maintainers;
> +  inherit (lib.options) mkEnableOption mkOption mkPackageOption mdDoc;
> +  inherit (lib.types) str path bool;

id prefer being more explicit and inline with other modules mentioned within that issue but happy to do either. ill leave it as the two lines for now, one for (lib) and one for (lib.types)

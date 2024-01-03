From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jellyfin: add directory options
Date: Wed, 03 Jan 2024 03:00:10 +0000
Message-ID: <277220.rc1440022785@nixpkgs.nixlore.dev>
In-Reply-To: <277220.rc1439908903@nixpkgs.nixlore.dev>
References: <277220@nixpkgs.nixlore.dev> <277220.rc1439908903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277220#discussion_r1440022785
X-GitHub-Login: eclairevoyant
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

@SuperSandro2000 disagree, there are collisions, and in general being explicit is preferable. It's also in line with other modules e.g. https://github.com/NixOS/nixpkgs/pull/267900/files

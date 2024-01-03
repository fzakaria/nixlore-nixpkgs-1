From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jellyfin: add directory options
Date: Wed, 03 Jan 2024 02:21:29 +0000
Message-ID: <277220.rc1440011190@nixpkgs.nixlore.dev>
In-Reply-To: <277220.rc1439908903@nixpkgs.nixlore.dev>
References: <277220@nixpkgs.nixlore.dev> <277220.rc1439908903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277220#discussion_r1440011190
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

moving to one line? I've done so now.
this feels odd with getting types from `lib.types.` is another line for that alright?

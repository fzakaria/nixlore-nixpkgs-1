From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jellyfin: add directory options
Date: Tue, 02 Jan 2024 22:13:34 +0000
Message-ID: <277220.rc1439908903@nixpkgs.nixlore.dev>
In-Reply-To: <277220.patch.ccf92aad9b5e@nixpkgs.nixlore.dev>
References: <277220@nixpkgs.nixlore.dev> <277220.patch.ccf92aad9b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277220#discussion_r1439908903
X-GitHub-Login: SuperSandro2000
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

Where the functions are exact under lib is an implementation detail, we can just take them all from lib itself.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: convert extraConfig to freeform type
Date: Fri, 29 Dec 2023 21:30:06 +0000
Message-ID: <277019.rc1438416063@nixpkgs.nixlore.dev>
In-Reply-To: <277019.rc1438372333@nixpkgs.nixlore.dev>
References: <277019@nixpkgs.nixlore.dev> <277019.rc1438372333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277019#discussion_r1438416063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -160,32 +163,29 @@ in
> [...]
> -    # FIXME this should become an RFC42-style settings attr
> -    extraConfig = mkOption {
> -      type = types.attrs;
> +    settings = mkOption {
> +      type = lib.types.submodule {
> +        freeformType = with lib.types; attrsOf (let
> +          typeList = [ attrs bool int str path package ];
> +        in oneOf typeList + (listOf typeList));

I was working locally on getting this fixed but got distracted. :)

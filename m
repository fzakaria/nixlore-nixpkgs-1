From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: convert extraConfig to freeform type
Date: Sun, 31 Dec 2023 11:20:07 +0000
Message-ID: <277019.rc1438867081@nixpkgs.nixlore.dev>
In-Reply-To: <277019.patch.7c1b4b22f98e@nixpkgs.nixlore.dev>
References: <277019@nixpkgs.nixlore.dev> <277019.patch.7c1b4b22f98e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277019#discussion_r1438867081
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -160,32 +163,30 @@ in
> [...]
>  
> -    # FIXME this should become an RFC42-style settings attr
> -    extraConfig = mkOption {
> -      type = types.attrs;
> +    settings = mkOption {
> +      type = lib.types.submodule {
> +        freeformType = with lib.types; attrsOf (let
> +          typeList = [ bool int str path package ];

I think this also needs to support `float` because of https://docs.paperless-ngx.com/configuration/#PAPERLESS_CONSUMER_BARCODE_UPSCALE.

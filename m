From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/os-release: add additional info
Date: Sun, 01 Sep 2024 23:56:35 +0000
Message-ID: <338461.rc1740218830@nixpkgs.nixlore.dev>
In-Reply-To: <338461.patch.3dec4d4a9e42@nixpkgs.nixlore.dev>
References: <338461@nixpkgs.nixlore.dev> <338461.patch.3dec4d4a9e42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338461#discussion_r1740218830
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -22,21 +22,26 @@ let
> [...]
>        ANSI_COLOR = optionalString isNixos "1;34";
>        IMAGE_ID = optionalString (config.system.image.id != null) config.system.image.id;
>        IMAGE_VERSION = optionalString (config.system.image.version != null) config.system.image.version;
> -    } // lib.optionalAttrs (cfg.variant_id != null) {
> -      VARIANT_ID = cfg.variant_id;
> +      VARIANT = optionalString (cfg.variantName != null) cfg.variantName;
> +      VARIANT_ID = optionalString (cfg.variant_id != null) cfg.variant_id;
> +      DEFAULT_HOSTNAME = config.networking.hostName;

```suggestion
      DEFAULT_HOSTNAME = config.networking.fqdnOrHostName;
```

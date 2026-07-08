From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing: Add apiKeyFile option (#401745)
Date: Wed, 08 Jul 2026 10:12:04 +0000
Message-ID: <401900.rc3543066287@nixpkgs.nixlore.dev>
In-Reply-To: <401900.patch.32dc2cc9c068@nixpkgs.nixlore.dev>
References: <401900@nixpkgs.nixlore.dev> <401900.patch.32dc2cc9c068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401900#discussion_r3543066287
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -334,6 +334,25 @@ let
> [...]
>        '')
> +    + (lib.throwIf (lib.hasAttrByPath [ "gui" "apiKey" ] cfg.settings)
> +      ''
> +        The option `services.syncthing.settings.gui.apiKey` should
> +        not be used because it leaks the plaintext value to the Nix store.
> +        Use `services.syncthing.apiKeyFile` instead.
> +      ''
> +      (

The proper way to do this in NixOS modules is to use assertions - as already done for e.g `cfg.overrideFolders` right below `###### implementation`.

From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: convert extraConfig to freeform type
Date: Thu, 28 Dec 2023 16:55:51 +0000
Message-ID: <277019.rc1437782714@nixpkgs.nixlore.dev>
In-Reply-To: <277019.patch.7c1b4b22f98e@nixpkgs.nixlore.dev>
References: <277019@nixpkgs.nixlore.dev> <277019.patch.7c1b4b22f98e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277019#discussion_r1437782714
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -24,9 +24,11 @@ let
> [...]
> -  } // (
> -    lib.mapAttrs (_: toString) cfg.extraConfig
> -  );
> +  } // (lib.mapAttrs (_: s:
> +    if (lib.isAttrs s || lib.isList s) then builtins.toJSON s
> +    else if lib.isBool s then lib.boolToString s
> +    else toString s
> +  ) cfg.settings);

Oooh neat! I like.

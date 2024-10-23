From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mediagoblin: init at 0.14.0, nixos/mediagoblin: init
Date: Wed, 23 Oct 2024 11:46:24 +0000
Message-ID: <350578.rc1812560341@nixpkgs.nixlore.dev>
In-Reply-To: <350578.patch.ff9dd57d3dda@nixpkgs.nixlore.dev>
References: <350578@nixpkgs.nixlore.dev> <350578.patch.ff9dd57d3dda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350578#discussion_r1812560341
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediagoblin.nix b/nixos/modules/services/web-apps/mediagoblin.nix
> @@ -0,0 +1,322 @@
> [...]
> +      else lib.generators.mkValueStringDefault { } v;
> +    } " = " k v;
> +
> +  iniFormat = pkgs.formats.ini { };
> +
> +  # we need to build our own GI_TYPELIB_PATH because celery and paster need this information, too and cannot easily be re-wrapped
> +  GI_TYPELIB_PATH = let
> +    needsGst = (cfg.settings.mediagoblin.plugins?"mediagoblin.media_types.audio") || (cfg.settings.mediagoblin.plugins?"mediagoblin.media_types.video");

I miss whitespace around the `?` operator

From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Mon, 29 Sep 2025 13:50:48 +0000
Message-ID: <423867.rc2388068297@nixpkgs.nixlore.dev>
In-Reply-To: <423867.rc2375640768@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.rc2375640768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2388068297
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +  REDIS_URL = ""; # build error if not defined
> +  TAILWINDCSS_INSTALL_DIR = "${tailwindcss_3}/bin";
> +
> +  nativeBuildInputs = [
> +    nodejs
> +    npmHooks.npmConfigHook
> +    finalAttrs.dawarichGems
> +    finalAttrs.dawarichGems.wrappedRuby

I'm actually not sure, this was copied from mastodon's package and I'm not familiar enough with the ruby ecosystem to know if this is needed:

https://github.com/NixOS/nixpkgs/blob/7ba106c912ac95e816f72e97c883bbf1493fcb57/pkgs/servers/mastodon/default.nix#L51-L52
https://github.com/NixOS/nixpkgs/blob/7ba106c912ac95e816f72e97c883bbf1493fcb57/pkgs/servers/mastodon/default.nix#L102-L105

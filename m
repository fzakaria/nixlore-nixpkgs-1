From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Thu, 14 Nov 2024 16:07:17 +0000
Message-ID: <355785.rc1842494492@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1842010558@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1842010558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1842494492
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/porn-vault.nix b/nixos/modules/services/web-apps/porn-vault.nix
> @@ -0,0 +1,269 @@
> [...]
> +              izzyPort = 8000;
> +              imagemagick = {
> +                convertPath = "convert";
> +                montagePath = "montage";
> +                identifyPath = "identify";
> +              };
> +            };
> +            import = {

Just tried and Porn-Vault can’t really work without all keys being there. I tried making a smaller default configuration, but then PV crashes as soon as I open the web app.

So either we keep that as an example but with no default settings at all (which would mean the user would have to provide that themselves, as PV won’t launch without its config file), or we keep the default as it is right now and if that doesn’t work for the user they can change it. Still, I believe the current default config should be a good default for most people since I’ve already moved it between many different PCs and different distros, and most people don’t seem to change much on it either.

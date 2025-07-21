From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: introduce settings and secrets
Date: Mon, 21 Jul 2025 10:41:03 +0000
Message-ID: <424594.rc2218800903@nixpkgs.nixlore.dev>
In-Reply-To: <424594.rc2217378746@nixpkgs.nixlore.dev>
References: <424594@nixpkgs.nixlore.dev> <424594.rc2217378746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424594#discussion_r2218800903
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -10,14 +10,23 @@ let
>    cfg = config.services.mastodon;
>    opt = options.services.mastodon;
>  
> +  # This should probably live in pkgs.formats, but pkgs.formats.keyValue doesn't suit our usecase yet.
> +  settingToEnvVar =

I did my own rfc-42-ification of systemd recently (https://github.com/NixOS/nixpkgs/pull/426692), and emily made some suggestions about potentially reworking systemd environment variable serialisation. But that would be its own PR, and more part of systemd support in nixpkgs, not something relevant to mastodon specifically. And probably wouldn't be a `pkgs.formats`, rather something as part of the special-casing systemd does for its ini-style config files that are already aware of lists.

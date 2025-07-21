From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: introduce settings and secrets
Date: Mon, 21 Jul 2025 12:42:55 +0000
Message-ID: <424594.rc2219099645@nixpkgs.nixlore.dev>
In-Reply-To: <424594.rc2217378746@nixpkgs.nixlore.dev>
References: <424594@nixpkgs.nixlore.dev> <424594.rc2217378746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424594#discussion_r2219099645
X-GitHub-Login: erictapen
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

Unfortunately this change hasn't to do anything with systemd specifically, it's about applications that use environment variables as a configuration system.

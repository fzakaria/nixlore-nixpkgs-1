From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mattermost: 9.11.11 -> 10.5.2; use formats.json; squash systemd-tmpfiles warning
Date: Thu, 20 Feb 2025 06:43:08 +0000
Message-ID: <376838.rc1962943864@nixpkgs.nixlore.dev>
In-Reply-To: <376838.patch.9f23ed664437@nixpkgs.nixlore.dev>
References: <376838@nixpkgs.nixlore.dev> <376838.patch.9f23ed664437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376838#discussion_r1962943864
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
> @@ -147,32 +147,29 @@ let
> [...]
> -        preferLocalBuild = true;
> -      }
> -    ) cfg.plugins;
> +  mattermostPluginDerivations = map (
> +    plugin:
> +    pkgs.stdenvNoCC.mkDerivation {
> +      name = "${cfg.package.name}-plugin";
> +      installPhase = ''

Missing phase hooks.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Mon, 29 Jan 2024 13:08:46 +0000
Message-ID: <283768.rc1469568894@nixpkgs.nixlore.dev>
In-Reply-To: <283768.patch.3a4131d9087e@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.patch.3a4131d9087e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1469568894
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netmaker/netmaker.nix b/nixos/modules/services/networking/netmaker/netmaker.nix
> @@ -0,0 +1,787 @@
> [...]
> +      type = with lib.types; path;
> +      default = "/etc/netmaker";
> +      description = lib.mdDoc ''
> +        A configuration directory to (currently) put NixOS module related configuration files in.
> +
> +        Following configuration files are used by default:
> +        - `''${config.services.netmaker.configDir}/env` - user editable environment variables
> +        - `''${config.services.netmaker.configDir}/env.generated` - generated environment variables

editable data belongs under /var/lib. /etc/ only really holds hardcoded configs which we cannot really pass directly to the program or we need a static path for other reasons.

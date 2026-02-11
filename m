From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: module settings, secrets management
Date: Wed, 11 Feb 2026 15:32:17 +0000
Message-ID: <416165.rc2793951774@nixpkgs.nixlore.dev>
In-Reply-To: <416165.rc2791738296@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev> <416165.rc2791738296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165#discussion_r2793951774
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sabnzbd/default.nix b/nixos/modules/services/networking/sabnzbd/default.nix
> @@ -0,0 +1,546 @@
> [...]
> +
> +      configFile = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        description = "Path to config file (deprecated, use `settings` instead)";
> +      };
> +
> +      stateDir = mkOption {

This is an old module (2010, from the SVN era of the NixOS repository...), hence why this "old-school" option.

It could probably be removed with an explanation of how to use bind mounts to replace it.

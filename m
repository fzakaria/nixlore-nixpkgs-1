From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/archisteamfarm: don't use asf abbreviation for more clarity
Date: Mon, 08 Jan 2024 22:39:44 +0000
Message-ID: <272147.rc1445429886@nixpkgs.nixlore.dev>
In-Reply-To: <272147.rc1445287130@nixpkgs.nixlore.dev>
References: <272147@nixpkgs.nixlore.dev> <272147.rc1445287130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272147#discussion_r1445429886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/archisteamfarm.nix b/nixos/modules/services/games/archisteamfarm.nix
> @@ -27,6 +27,9 @@ let
>        PasswordFormat = 4;
>        Enabled = c.enabled;
>      });
> +
> +    # TODO: drop with 24.11
> +    stateDirectory = if lib.versionAtLeast config.system.stateVersion "24.05" then "/var/lib/archisteamfarm" else "/var/lib/asf";

> Why should this be dropped with 24.11?

Because I don't want to carry the backwards compatibility forever and I can't test if it continues to work.

>  After all the recommendation is for stateVersion to be not changed and the removal would break things.

Good point, I changed it, that people should set the stateDirectory option.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clight: disable autostart service
Date: Mon, 23 Oct 2023 18:38:22 +0000
Message-ID: <262624.rc1369106950@nixpkgs.nixlore.dev>
In-Reply-To: <262624.patch.178cc6cd034e@nixpkgs.nixlore.dev>
References: <262624@nixpkgs.nixlore.dev> <262624.patch.178cc6cd034e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262624#discussion_r1369106950
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/clight.nix b/nixos/modules/services/x11/clight.nix
> @@ -106,6 +106,8 @@ in {
>        };
>      };
>  
> +    systemd.user.services."app-clight@autostart".enable =
> +      !lib.any (x: x == "/etc/xdg/autostart") config.environment.pathsToLink;

Why don't we use xdg.autostart.enable? It would probably be a lot faster. Also since it is enabled by default, why do we even have an alternative Implementation in the first place?

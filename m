From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/archisteamfarm: don't use asf abbreviation for more clarity
Date: Sun, 21 Jan 2024 00:55:25 +0000
Message-ID: <272147.rc1460698067@nixpkgs.nixlore.dev>
In-Reply-To: <272147.rc1445555441@nixpkgs.nixlore.dev>
References: <272147@nixpkgs.nixlore.dev> <272147.rc1445555441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272147#discussion_r1460698067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/archisteamfarm.nix b/nixos/modules/services/games/archisteamfarm.nix
> @@ -161,31 +161,33 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> +    # TODO: drop with 24.11
> +    services.archisteamfarm.dataDir = lib.mkIf (lib.versionAtLeast config.system.stateVersion "24.05") "/var/lib/asf";

Sure. Maybe I should drop that option entirely in another PR since I am not regularly testing it.

Also dropped with lib, since it is discouraged anyway.

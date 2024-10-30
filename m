From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add backup & restore scripts
Date: Wed, 30 Oct 2024 21:46:10 +0000
Message-ID: <278704.rc1823434097@nixpkgs.nixlore.dev>
In-Reply-To: <278704.r2406365186@nixpkgs.nixlore.dev>
References: <278704@nixpkgs.nixlore.dev> <278704.r2406365186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278704#discussion_r1823434097
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-backup.nix b/nixos/modules/services/web-apps/nextcloud-backup.nix
> @@ -0,0 +1,196 @@
> [...]
> +      description = lib.mdDoc ''
> +        A script that restores the Nextcloud instance from a given backup.
> +      '';
> +    };
> +  };
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [
> +      backupScript

This doesn't use the options defined above so if I were to change them it wouldn't reflect here. Is this intentional, the why do the options even exist?

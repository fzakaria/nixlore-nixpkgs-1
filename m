From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nextcloud: use LoadCredential to read secrets
Date: Sun, 22 Dec 2024 20:40:54 +0000
Message-ID: <367433.rc1895051714@nixpkgs.nixlore.dev>
In-Reply-To: <367433.patch.2ce1e841032e@nixpkgs.nixlore.dev>
References: <367433@nixpkgs.nixlore.dev> <367433.patch.2ce1e841032e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367433#discussion_r1895051714
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -85,18 +85,56 @@ let
> [...]
> +      # NOTE: This wrapper is both used in the internal nextcloud service units
> +      #       and by users outside a service context for administration. As such,
> +      #       when there's an existing CREDENTIALS_DIRECTORY, we inherit it for use
> +      #       in the nix_read_secret() php function.
> +      #       When there's no CREDENTIALS_DIRECTORY we try to use systemd-run to
> +      #       load the credentials just as in a service unit.
> +      # NOTE: If there are no credentials that are required at runtime then there's no need
> +      #       to load any credentials.

IMO we should always execute the script the same way to avoid edge cases and to make testing changes easier.

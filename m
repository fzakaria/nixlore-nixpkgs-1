From: "DrakeTDL" <DrakeTDL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stash: fix applying passwordFile, plugins, and scrapers options and settings.stash example
Date: Thu, 20 Feb 2025 21:25:02 +0000
Message-ID: <380462.rc1964359769@nixpkgs.nixlore.dev>
In-Reply-To: <380462.rc1963869828@nixpkgs.nixlore.dev>
References: <380462@nixpkgs.nixlore.dev> <380462.rc1963869828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380462#discussion_r1964359769
X-GitHub-Login: DrakeTDL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
> @@ -514,7 +514,7 @@ in
>                install -d ${cfg.settings.generated}
>                if [[ ! -z "${toString cfg.mutableSettings}" || ! -f ${cfg.dataDir}/config.yml ]]; then
>                  env \
> -                  password=$(< ${cfg.passwordFile}) \
> +                  password=${optionalString (cfg.passwordFile != null) "$(< ${cfg.passwordFile})"} \

In this case, it would be functionally the same because if the password env was omitted, than strenv would set $password as an empty string anyways.

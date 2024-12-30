From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pds: init at 0.4.74, nixos/pds: init
Date: Mon, 30 Dec 2024 19:52:13 +0000
Message-ID: <350645.rc1899760633@nixpkgs.nixlore.dev>
In-Reply-To: <350645.rc1895158877@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev> <350645.rc1895158877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645#discussion_r1899760633
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pds.nix b/nixos/modules/services/web-apps/pds.nix
> @@ -0,0 +1,232 @@
> [...]
> +
> +  pdsadminWrapper =
> +    let
> +      cfgSystemd = config.systemd.services.pds.serviceConfig;
> +    in
> +    pkgs.writeShellScriptBin "pdsadmin" ''
> +      DUMMY_PDS_ENV_FILE="$(mktemp)"
> +      trap 'rm -f "$DUMMY_PDS_ENV_FILE"' EXIT

Cause the script tries to `source` it and it almost always does not exist (the default is `/pds/pds.env` which looks docker-ish) but even if it does we still want to use our variables instead
https://github.com/bluesky-social/pds/blob/main/pdsadmin/account.sh#L6-L7

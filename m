From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: mirror upstream admin user creation more closely
Date: Fri, 04 Apr 2025 15:23:51 +0000
Message-ID: <367545.rc2029025719@nixpkgs.nixlore.dev>
In-Reply-To: <367545.rc2016270013@nixpkgs.nixlore.dev>
References: <367545@nixpkgs.nixlore.dev> <367545.rc2016270013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367545#discussion_r2029025719
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -374,17 +374,20 @@ in
> [...]
> -        superuserState="$PAPERLESS_ADMIN_USER:$PAPERLESS_ADMIN_PASSWORD"
> -        superuserStateFile="${cfg.dataDir}/superuser-state"
> -
> -        if [[ $(cat "$superuserStateFile" 2>/dev/null) != "$superuserState" ]]; then
> -          ${cfg.package}/bin/paperless-ngx manage_superuser
> -          echo "$superuserState" > "$superuserStateFile"
> +
> +        if ${lib.boolToString (cfg.passwordFile != null)} || [[ -n $PAPERLESS_ADMIN_PASSWORD ]]; then

`-n` is more explizit

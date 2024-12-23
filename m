From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: mirror upstream admin user creation more closely
Date: Mon, 23 Dec 2024 09:10:12 +0000
Message-ID: <367545.rc1895503542@nixpkgs.nixlore.dev>
In-Reply-To: <367545.patch.7afa349ea8b0@nixpkgs.nixlore.dev>
References: <367545@nixpkgs.nixlore.dev> <367545.patch.7afa349ea8b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367545#discussion_r1895503542
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -327,17 +327,20 @@ in
> [...]
> -        superuserState="$PAPERLESS_ADMIN_USER:$PAPERLESS_ADMIN_PASSWORD"
> -        superuserStateFile="${cfg.dataDir}/superuser-state"
> -
> -        if [[ $(cat "$superuserStateFile" 2>/dev/null) != "$superuserState" ]]; then
> -          ${cfg.package}/bin/paperless-ngx manage_superuser
> -          echo "$superuserState" > "$superuserStateFile"
> +
> +        if ${if cfg.passwordFile != null then "true" else "false"} || [[ -n $PAPERLESS_ADMIN_PASSWORD ]]; then

Nit: `lib.boolToString`

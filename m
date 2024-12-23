From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: mirror upstream admin user creation more closely
Date: Mon, 23 Dec 2024 09:14:29 +0000
Message-ID: <367545.rc1895507917@nixpkgs.nixlore.dev>
In-Reply-To: <367545.patch.7afa349ea8b0@nixpkgs.nixlore.dev>
References: <367545@nixpkgs.nixlore.dev> <367545.patch.7afa349ea8b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367545#discussion_r1895507917
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -327,17 +327,20 @@ in
> [...]
> -          echo "$superuserState" > "$superuserStateFile"
> +
> +        if ${if cfg.passwordFile != null then "true" else "false"} || [[ -n $PAPERLESS_ADMIN_PASSWORD ]]; then
> +          export PAPERLESS_ADMIN_USER="''${PAPERLESS_ADMIN_USER:-admin}"
> +          if [[ -e $CREDENTIALS_DIRECTORY/PAPERLESS_ADMIN_PASSWORD ]]; then
> +            PAPERLESS_ADMIN_PASSWORD=$(cat "$CREDENTIALS_DIRECTORY/PAPERLESS_ADMIN_PASSWORD")
> +            export PAPERLESS_ADMIN_PASSWORD
> +          fi

I assume this check exists to not override the password env var unconditionally?

It'd be great to explain a little (ideally in the commit message) how exactly your patch fixes the issue.

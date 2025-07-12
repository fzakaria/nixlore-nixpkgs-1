From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: introduce settings and secrets
Date: Sat, 12 Jul 2025 14:09:00 +0000
Message-ID: <424594.rc2202684724@nixpkgs.nixlore.dev>
In-Reply-To: <424594.patch.42a9db201fa3@nixpkgs.nixlore.dev>
References: <424594@nixpkgs.nixlore.dev> <424594.patch.42a9db201fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424594#discussion_r2202684724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -892,10 +976,13 @@ in
> [...]
>                ACTIVE_RECORD_ENCRYPTION_PRIMARY_KEY="$(cat ${cfg.activeRecordEncryptionPrimaryKeyFile})"
> -              SECRET_KEY_BASE="$(cat ${cfg.secretKeyBaseFile})"
> +              SECRET_KEY_BASE="$(cat ${cfg.secrets.SECRET_KEY_BASE})"
>                VAPID_PRIVATE_KEY="$(cat ${cfg.vapidPrivateKeyFile})"
>                VAPID_PUBLIC_KEY="$(cat ${cfg.vapidPublicKeyFile})"
>              ''
> +            + (lib.concatMapAttrsStringSep "" (name: path: ''
> +              ${name}="$(cat ${path})"

Should we quote the path just to be sure?

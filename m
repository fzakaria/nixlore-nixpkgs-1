From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: introduce settings and secrets
Date: Sun, 27 Jul 2025 21:19:27 +0000
Message-ID: <424594.rc2234137029@nixpkgs.nixlore.dev>
In-Reply-To: <424594.rc2233628534@nixpkgs.nixlore.dev>
References: <424594@nixpkgs.nixlore.dev> <424594.rc2233628534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424594#discussion_r2234137029
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -892,16 +988,16 @@ in
> [...]
>                ACTIVE_RECORD_ENCRYPTION_PRIMARY_KEY="$(cat ${cfg.activeRecordEncryptionPrimaryKeyFile})"
> -              SECRET_KEY_BASE="$(cat ${cfg.secretKeyBaseFile})"
> +              SECRET_KEY_BASE="$(cat ${cfg.secrets.SECRET_KEY_BASE})"
>                VAPID_PRIVATE_KEY="$(cat ${cfg.vapidPrivateKeyFile})"
>                VAPID_PUBLIC_KEY="$(cat ${cfg.vapidPublicKeyFile})"
>              ''
> +            + (lib.concatMapAttrsStringSep "" (name: path: ''
> +              ${name}="$(cat '${path}')"

Oh makes sense. I added eou pipefail for the script. Thanks for testing the feature.

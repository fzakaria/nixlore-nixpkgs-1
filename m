From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: introduce settings and secrets
Date: Sun, 27 Jul 2025 03:47:40 +0000
Message-ID: <424594.rc2233631187@nixpkgs.nixlore.dev>
In-Reply-To: <424594.patch.42a9db201fa3@nixpkgs.nixlore.dev>
References: <424594@nixpkgs.nixlore.dev> <424594.patch.42a9db201fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424594#discussion_r2233631187
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -892,16 +988,16 @@ in
>                ACTIVE_RECORD_ENCRYPTION_DETERMINISTIC_KEY="$(cat ${cfg.activeRecordEncryptionDeterministicKeyFile})"
>                ACTIVE_RECORD_ENCRYPTION_KEY_DERIVATION_SALT="$(cat ${cfg.activeRecordEncryptionKeyDerivationSaltFile})"
>                ACTIVE_RECORD_ENCRYPTION_PRIMARY_KEY="$(cat ${cfg.activeRecordEncryptionPrimaryKeyFile})"
> -              SECRET_KEY_BASE="$(cat ${cfg.secretKeyBaseFile})"
> +              SECRET_KEY_BASE="$(cat ${cfg.secrets.SECRET_KEY_BASE})"

```suggestion
```
This is duplicated with the new hunk below.

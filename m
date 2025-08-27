From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Wed, 27 Aug 2025 17:01:26 +0000
Message-ID: <388463.rc2304699926@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2304699926
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -105,107 +109,205 @@ let
> [...]
> +        ''
> +          dovecot_config_version = ${cfg.settings.configVersion}
> +          dovecot_storage_version = ${cfg.settings.storageVersion}
> +          base_dir = ${baseDir}
> +          protocols = ${concatStringsSep " " cfg.protocols}
> +          sendmail_path = /run/wrappers/bin/sendmail
> +          mail_plugin_dir = /run/current-system/sw/lib/dovecot/modules
> +          # defining mail_plugins must be done before the first protocol {} filter because of https://doc.dovecot.org/configuration_manual/config_file/config_file_syntax/#variable-expansion

The link is stale, for 2.4 the link should be
```suggestion
          # defining mail_plugins must be done before the first protocol {} filter because of https://doc.dovecot.org/2.4.0/core/settings/syntax.html#variable-expansion
```

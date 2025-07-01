From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 01 Jul 2025 21:43:44 +0000
Message-ID: <388463.rc2178591101@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2177748844@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2177748844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2178591101
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -106,107 +110,205 @@ let
> [...]
> +          mail_plugin_dir = /run/current-system/sw/lib/dovecot/modules
> +          # defining mail_plugins must be done before the first protocol {} filter because of https://doc.dovecot.org/configuration_manual/config_file/config_file_syntax/#variable-expansion
> +          mail_plugins = $mail_plugins ${concatStringsSep " " cfg.mailPlugins.globally.enable}
> +        ''
> +
> +        (concatMapAttrsStringSep "\n" (protocol: plugins: ''
> +          protocol ${protocol} {
> +            mail_plugins = $mail_plugins ${concatStringsSep " " plugins.enable}

Probably!

From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 17 Jun 2025 09:42:33 +0000
Message-ID: <388463.rc2151820300@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2151820300
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -106,107 +109,209 @@ let
> [...]
> +          sendmail_path = /run/wrappers/bin/sendmail
> +          mail_plugin_dir = /run/current-system/sw/lib/dovecot/modules
> +          # defining mail_plugins must be done before the first protocol {} filter because of https://doc.dovecot.org/configuration_manual/config_file/config_file_syntax/#variable-expansion
> +          mail_plugins = $mail_plugins ${concatStringsSep " " cfg.mailPlugins.globally.enable}
> +        ''
> +
> +        (concatStringsSep "\n" (
> +          mapAttrsToList (protocol: plugins: ''

Can be simplified using [`concatMapAttrsStringSep`](https://noogle.dev/f/lib/concatMapAttrsStringSep)

```suggestion
        (concatMapAttrsStringSep "\n" (protocol: plugins: ''
```

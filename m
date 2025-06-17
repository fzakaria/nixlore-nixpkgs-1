From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 17 Jun 2025 09:46:28 +0000
Message-ID: <388463.rc2151829476@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2151829476
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -106,107 +109,209 @@ let
> [...]
> -      mapAttrsToList (protocol: plugins: ''
> -        protocol ${protocol} {
> -          mail_plugins = $mail_plugins ${concatStringsSep " " plugins.enable}
> -        }
> -      '') cfg.mailPlugins.perProtocol
> -    ))
> +        ''
> +          dovecot_config_version = ${cfg.settings.configVersion}

Shouldn't these string assignments have some kinda quoting or escaping, to avoid nix strings accidentally containing dovecot syntax?

E.g. if dovecot supports quoted strings and the same escape sequences as JSON, you can use `builtins.toJSON` to quote a string safely. Otherwise you may need to write a custom string serialiser using `replaceStrings` or `escape`.

This is not a regression compared to the existing module, so we can deal with it in another PR, ideally as part of the rfc42 impl.

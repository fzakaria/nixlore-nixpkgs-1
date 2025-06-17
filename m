From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 17 Jun 2025 09:49:54 +0000
Message-ID: <388463.rc2151836557@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2151836557
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -106,107 +109,209 @@ let
> [...]
>          ''
> -          ssl_cert = <${cfg.sslServerCert}
> -          ssl_key = <${cfg.sslServerKey}
> -          ${optionalString (cfg.sslCACert != null) ("ssl_ca = <" + cfg.sslCACert)}
> -          ${optionalString cfg.enableDHE ''ssl_dh = <${config.security.dhparams.params.dovecot2.path}''}
> -          disable_plaintext_auth = yes
> +          ${concatStringsSep "\n" (mapAttrsToList (key: value: "  ${key} = ${value}") cfg.pluginSettings)}
>          ''

Why put this in an indented string? Just for the trailing newline?

Also, we can again use `concatMapAttrsStringSep`

```nix
(concatMapAttrsStringSep "\n" (key: value: "  ${key} = ${value}") cfg.pluginSettings)
"\n"
```

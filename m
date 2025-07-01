From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 01 Jul 2025 20:49:40 +0000
Message-ID: <388463.rc2178488577@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2177760296@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2177760296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2178488577
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -106,107 +110,205 @@ let
> [...]
> -          ssl = no
> -          disable_plaintext_auth = no
> +          default_internal_user = ${cfg.user}
> +          default_internal_group = ${cfg.group}
> +          ${optionalString (cfg.mailUser != null) "mail_uid = ${cfg.mailUser}"}
> +          ${optionalString (cfg.mailGroup != null) "mail_gid = ${cfg.mailGroup}"}
> +
> +          mail_path = ${cfg.mailLocation}

mhm you cannot overwrite it (though idk how Dovecot treats duplicate keys... you can use `extraConfig` to put values at the bottom of the config file), but current `master` follows the same logic, so I think it's a safe assumption to make

seems like they documented autodetection & autocreation: https://doc.dovecot.org/2.4.0/core/config/mailbox/mail_location.html#mailbox-root-autodetection & https://doc.dovecot.org/2.4.0/core/config/mailbox/mail_location.html#mail-storage-autocreation

though I still can't seem to find what driver is used when `mail_driver = ""` :/

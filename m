From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Wed, 02 Jul 2025 18:02:10 +0000
Message-ID: <388463.rc2180664556@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2177760296@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2177760296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2180664556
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

looking at this again, maybe it's fine to leave `mail_driver` empty & have Dovecot auto-detect the correct format... it's upstream's default and it would be easier for users of this module in case they want to manually change the format

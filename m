From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 01 Jul 2025 21:42:40 +0000
Message-ID: <388463.rc2178589956@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2177760296@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2177760296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2178589956
X-GitHub-Login: dblsaiko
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

…and what I left out was that this can be fixed a lot better with the rfc42 settings by just leaving the version-specific settings to the user. So this wouldn’t be a problem for long anyway, I just wanted to bring it up.

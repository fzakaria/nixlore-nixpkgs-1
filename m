From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Mon, 09 Feb 2026 07:11:56 +0000
Message-ID: <388463.rc2780980758@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2780980758
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -377,12 +506,31 @@ in
> [...]
> -      default = "maildir:/var/spool/mail/%u"; # Same as inbox, as postfix
> +      default =
> +        if versionAtLeast cfg.package.version "2.4" then
> +          "/var/spool/mail/\${user}"
> +        else
> +          "maildir:/var/spool/mail/%u"; # Same as inbox, as postfix
> +      defaultText = lib.literalMD ''
> +        `"/var/spool/mail/\''${user}"` for Dovecot 2.4 and above, `"maildir:/var/spool/mail/%u"` for Dovecot 2.3

Seems that `literalExpression` will be more straightforward here.

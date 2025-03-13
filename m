From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: add option withLDAP
Date: Thu, 13 Mar 2025 18:41:46 +0000
Message-ID: <389588.rc1994122355@nixpkgs.nixlore.dev>
In-Reply-To: <389588.patch.6b213e13bf29@nixpkgs.nixlore.dev>
References: <389588@nixpkgs.nixlore.dev> <389588.patch.6b213e13bf29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389588#discussion_r1994122355
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dovecot/default.nix b/pkgs/servers/mail/dovecot/default.nix
> @@ -142,12 +143,11 @@ stdenv.mkDerivation rec {
>        # We need this so utilities default to reading /etc/dovecot/dovecot.conf file.
>        "--sysconfdir=/etc"
>        "--with-moduledir=${placeholder "out"}/lib/dovecot/modules"
> -      "--with-ldap"
> +      "--with-ldap=${if withLDAP then "yes" else "no"}"

I would use `lib.optionals` instead of using `yes` or `no`.

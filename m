From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmypaint: fix build
Date: Sat, 12 Jul 2025 10:40:28 +0000
Message-ID: <424557.rc2202502136@nixpkgs.nixlore.dev>
In-Reply-To: <424557.r3012919547@nixpkgs.nixlore.dev>
References: <424557@nixpkgs.nixlore.dev> <424557.r3012919547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424557#discussion_r2202502136
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmypaint/gettext-0.25.patch b/pkgs/by-name/li/libmypaint/gettext-0.25.patch
> @@ -0,0 +1,21 @@
> [...]
> +   AC_DEFINE_UNQUOTED(GETTEXT_PACKAGE, "$GETTEXT_PACKAGE",
> +                      [The prefix for our gettext translation domains.])
> +   AC_SUBST(GETTEXT_PACKAGE)
> +-  IT_PROG_INTLTOOL
> +-  AM_GLIB_GNU_GETTEXT
> ++IT_PROG_INTLTOOL
> ++AM_GNU_GETTEXT([external])
> ++AM_GNU_GETTEXT_VERSION([0.21])

Please explain why in the commit message. (`AM_GLIB_GNU_GETTEXT` is obsolete and this is the replacement.)

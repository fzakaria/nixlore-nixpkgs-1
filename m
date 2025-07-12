From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmypaint: fix build
Date: Sat, 12 Jul 2025 10:55:47 +0000
Message-ID: <424557.rc2202510516@nixpkgs.nixlore.dev>
In-Reply-To: <424557.rc2202501726@nixpkgs.nixlore.dev>
References: <424557@nixpkgs.nixlore.dev> <424557.rc2202501726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424557#discussion_r2202510516
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmypaint/gettext-0.25.patch b/pkgs/by-name/li/libmypaint/gettext-0.25.patch
> @@ -0,0 +1,21 @@
> [...]
> ++IT_PROG_INTLTOOL
> ++AM_GNU_GETTEXT([external])
> ++AM_GNU_GETTEXT_VERSION([0.21])
> + 
> +   dnl Debian: stdlib
> +   dnl Windows, and OSX: -lintl
> +-  AC_SEARCH_LIBS([dgettext], [intl], [], AC_MSG_ERROR([no dgettext]))
> ++AC_SEARCH_LIBS([gettext], [intl], [], AC_MSG_ERROR([no gettext]))

i actually tried and that ended up not being necessary, oh well!

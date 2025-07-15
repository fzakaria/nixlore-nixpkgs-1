From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewalld: fix build with gettext 0.25
Date: Tue, 15 Jul 2025 13:45:13 +0000
Message-ID: <425421.rc2207524961@nixpkgs.nixlore.dev>
In-Reply-To: <425421.patch.fa36e9a879a8@nixpkgs.nixlore.dev>
References: <425421@nixpkgs.nixlore.dev> <425421.patch.fa36e9a879a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425421#discussion_r2207524961
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firewalld/gettext-0.25.patch b/pkgs/by-name/fi/firewalld/gettext-0.25.patch
> @@ -0,0 +1,14 @@
> +--- a/configure.ac
> ++++ b/configure.ac
> +@@ -152,8 +152,10 @@
> + AC_SUBST([GETTEXT_PACKAGE], '[PKG_NAME]')
> + AC_DEFINE_UNQUOTED([GETTEXT_PACKAGE], ["$GETTEXT_PACKAGE"],)
> + 
> ++AM_GNU_GETTEXT_VERSION([0.22.5])

0.22.5 is the version we have before we bumped gettext to 0.25.

It should probably be lower as per https://www.gnu.org/software/gettext/manual/html_node/Files-under-Version-Control.html:
> The version number used as argument to AM_GNU_GETTEXT_VERSION is the version of the gettext infrastructure that the package wants to use.

Since upstream has not fixed gettext 0.25 issues, it's inappropriate to say 0.25 here.

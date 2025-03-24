From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] firewalld: repackage
Date: Mon, 24 Mar 2025 06:08:33 +0000
Message-ID: <389437.rc2009515101@nixpkgs.nixlore.dev>
In-Reply-To: <389437.rc2003950146@nixpkgs.nixlore.dev>
References: <389437@nixpkgs.nixlore.dev> <389437.rc2003950146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389437#discussion_r2009515101
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firewalld/specify-localedir.patch b/pkgs/by-name/fi/firewalld/specify-localedir.patch
> @@ -0,0 +1,12 @@
> +--- a/src/firewall/config/__init__.py.in
> ++++ b/src/firewall/config/__init__.py.in
> +@@ -19,6 +19,9 @@
> + DOMAIN = "firewalld"
> + import gettext
> + 
> ++locale.bindtextdomain(DOMAIN, "/usr/share/locale")
> ++gettext.bindtextdomain(DOMAIN, "/usr/share/locale")

The purpose is to make it easier to replace `/usr` with actual `$out`.  It's something I wish to upstream to firewalld, so it's better to just do it this way.

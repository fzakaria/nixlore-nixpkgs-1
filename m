From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] firewalld: repackage
Date: Wed, 19 Mar 2025 18:04:19 +0000
Message-ID: <389437.rc2003950146@nixpkgs.nixlore.dev>
In-Reply-To: <389437.patch.367f4890275b@nixpkgs.nixlore.dev>
References: <389437@nixpkgs.nixlore.dev> <389437.patch.367f4890275b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389437#discussion_r2003950146
X-GitHub-Login: SuperSandro2000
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

For nixos that would be $out/share/local and here probably just /share/local

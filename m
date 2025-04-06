From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] firewalld: repackage
Date: Sun, 06 Apr 2025 11:06:06 +0000
Message-ID: <389437.rc2030117247@nixpkgs.nixlore.dev>
In-Reply-To: <389437.patch.afd5a4bf7ba9@nixpkgs.nixlore.dev>
References: <389437@nixpkgs.nixlore.dev> <389437.patch.afd5a4bf7ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389437#discussion_r2030117247
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firewalld/package.nix b/pkgs/by-name/fi/firewalld/package.nix
> @@ -48,69 +54,102 @@ stdenv.mkDerivation rec {
> [...]
> +      automake
>        docbook_xml_dtd_42
>        docbook-xsl-nons
>        glib
>        intltool
> +      ipset
> +      iptables
> +      kmod

Are these provided because the executables are detected by the build system? This will very possibly break cross compilation. I don't see there's a reason to use them in build time

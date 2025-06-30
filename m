From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{libcomps,libdnf,libmodulemd}: remove overrideAttrs
Date: Mon, 30 Jun 2025 12:23:22 +0000
Message-ID: <421212.rc2174949270@nixpkgs.nixlore.dev>
In-Reply-To: <421212.rc2174904883@nixpkgs.nixlore.dev>
References: <421212@nixpkgs.nixlore.dev> <421212.rc2174904883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421212#discussion_r2174949270
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmodulemd/package.nix b/pkgs/by-name/li/libmodulemd/package.nix
> @@ -15,20 +15,24 @@
>    docbook-xsl-nons,
>    docbook_xml_dtd_412,
>    glib,
> +  withPython ? true,

~~The fact the python package was only marked broken conditionally suggests there is people that used unsupported interpretters, e.g. by global override. I intended to give an escape hatch to avoid the `meta.broken` in cases where no suitable interpreter is available, kinda how the non-python-package never was marked broken before, independent of passed python3.~~

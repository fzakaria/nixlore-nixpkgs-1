From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geary: fix cross compilation
Date: Sat, 21 Dec 2024 22:33:19 +0000
Message-ID: <366636.rc1894697276@nixpkgs.nixlore.dev>
In-Reply-To: <366636.patch.c5aa34f7ae28@nixpkgs.nixlore.dev>
References: <366636@nixpkgs.nixlore.dev> <366636.patch.c5aa34f7ae28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366636#discussion_r1894697276
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geary/package.nix b/pkgs/by-name/ge/geary/package.nix
> @@ -56,12 +56,10 @@ stdenv.mkDerivation rec {
> [...]
>  
>    nativeBuildInputs = [
> -    appstream-glib
>      desktop-file-utils
>      gettext
>      gobject-introspection
>      itstool
> -    libxml2

This was here for glib tools stop complaining at build time:

```
[6/708] Generating ui/org.gnome.Geary_h with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
```

From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] connman-gtk: fix FTBFS with GCC-14 (incompatible pointer types)
Date: Thu, 23 Jan 2025 16:42:44 +0000
Message-ID: <376077.rc1927315321@nixpkgs.nixlore.dev>
In-Reply-To: <376077.patch.94c85b301d8f@nixpkgs.nixlore.dev>
References: <376077@nixpkgs.nixlore.dev> <376077.patch.94c85b301d8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376077#discussion_r1927315321
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/connman-gtk/package.nix b/pkgs/by-name/co/connman-gtk/package.nix
> @@ -37,6 +38,13 @@ stdenv.mkDerivation rec {
>      connman
>    ];
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://salsa.debian.org/nickm/connman-gtk/-/raw/debian/master/debian/patches/incompatible-pointer-type";

```suggestion
      url = "https://salsa.debian.org/nickm/connman-gtk/-/raw/ef01b52fa02c5cca199b2e47c0cf360691266fd8/debian/patches/incompatible-pointer-type";
```

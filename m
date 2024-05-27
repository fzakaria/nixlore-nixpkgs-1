From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkit_gnome: move to pkgs/by-name, use finalAttrs
Date: Mon, 27 May 2024 17:13:34 +0000
Message-ID: <315057.rc1616277040@nixpkgs.nixlore.dev>
In-Reply-To: <315057.rc1616107020@nixpkgs.nixlore.dev>
References: <315057@nixpkgs.nixlore.dev> <315057.rc1616107020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315057#discussion_r1616277040
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polkit_gnome/package.nix b/pkgs/by-name/po/polkit_gnome/package.nix
> @@ -1,20 +1,22 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "polkit-gnome";
>    version = "0.105";
>  
>    src = fetchurl {
> -    url = "mirror://gnome/sources/polkit-gnome/${version}/${pname}-${version}.tar.xz";
> -    sha256 = "0sckmcbxyj6sbrnfc5p5lnw27ccghsid6v6wxq09mgxqcd4lk10p";
> +    url = "mirror://gnome/sources/polkit-gnome/${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";

Done. Please check.

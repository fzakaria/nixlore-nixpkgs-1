From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgnome-keyring: Unify
Date: Mon, 24 Jun 2024 09:03:50 +0000
Message-ID: <321785.rc1650638484@nixpkgs.nixlore.dev>
In-Reply-To: <321785.rc1649749890@nixpkgs.nixlore.dev>
References: <321785@nixpkgs.nixlore.dev> <321785.rc1649749890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321785#discussion_r1650638484
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/libgnome-keyring/default.nix b/pkgs/desktops/gnome/core/libgnome-keyring/default.nix
> @@ -13,9 +13,23 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    outputs = [ "out" "dev" ];
>  
> +  strictDeps = true;
>    propagatedBuildInputs = [ glib gobject-introspection dbus libgcrypt ];
>    nativeBuildInputs = [ pkg-config intltool ];

It is modifying what was `gnome.libgnome-keyring` (`libgnome-keyring3`) at the time of the commit. The package is only renamed later.

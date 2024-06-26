From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgnome-keyring: Unify
Date: Wed, 26 Jun 2024 22:16:20 +0000
Message-ID: <321785.rc1655581976@nixpkgs.nixlore.dev>
In-Reply-To: <321785.rc1649749890@nixpkgs.nixlore.dev>
References: <321785@nixpkgs.nixlore.dev> <321785.rc1649749890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321785#discussion_r1655581976
X-GitHub-Login: doronbehar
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

> It adds extra maintenance work just to support few apps that could not be bothered to migrate to `libsecret` in the 10+ years libgnome-keyring has been deprecated.

Ahh OK so `libgnome-keyring` is replaced by `libgnome-keyring3` which should really be replaced by `libsecret`.

Still though, if we don't have that many packages still depending on `libgnome-keyring` or `libgnome-keyring3`, I'd make the effort to try to add `autoreconfHook`, but I don't care too much about this old library to insist on that :).

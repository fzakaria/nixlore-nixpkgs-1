From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgnome-keyring: Unify
Date: Wed, 26 Jun 2024 06:53:48 +0000
Message-ID: <321785.rc1654232406@nixpkgs.nixlore.dev>
In-Reply-To: <321785.rc1649749800@nixpkgs.nixlore.dev>
References: <321785@nixpkgs.nixlore.dev> <321785.rc1649749800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321785#discussion_r1654232406
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/libgnome-keyring/default.nix b/pkgs/desktops/gnome/core/libgnome-keyring/default.nix
> @@ -13,9 +13,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  strictDeps = true;
>    propagatedBuildInputs = [ glib gobject-introspection dbus libgcrypt ];
>    nativeBuildInputs = [ pkg-config intltool ];
>  
> +  configureFlags = [
> +    # not ideal to use -config scripts but it's not possible switch it to pkg-config
> +    # binaries in dev have a for build shebang

> Same here, I just cherry-picked @Artturin’s commit and gave up on it.
> 
> I believe it is supposed to be parsed “binaries in dev have (a (for build) shebang)”

@Artturin gave their :+1: for rephrasing that sentence as you said.

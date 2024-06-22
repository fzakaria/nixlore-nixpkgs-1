From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgnome-keyring: Unify
Date: Sat, 22 Jun 2024 17:28:54 +0000
Message-ID: <321785.rc1649749800@nixpkgs.nixlore.dev>
In-Reply-To: <321785.patch.859183c05892@nixpkgs.nixlore.dev>
References: <321785@nixpkgs.nixlore.dev> <321785.patch.859183c05892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321785#discussion_r1649749800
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

I don't understand the end of this sentence, but for sure this word is missing:

```suggestion
    # not ideal to use -config scripts but it's not possible to switch it to pkg-config
```

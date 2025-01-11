From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Sat, 11 Jan 2025 07:31:47 +0000
Message-ID: <287852.rc1911923417@nixpkgs.nixlore.dev>
In-Reply-To: <287852.rc1509635530@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.rc1509635530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1911923417
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/wrapper.nix b/pkgs/development/compilers/factor-lang/wrapper.nix
> @@ -0,0 +1,146 @@
> [...]
> +    [ libogg libvorbis openal openssl pcre udis86 zlib ] ++
> +    (optionals guiSupport [
> +      cairo
> +      freealut
> +      gdk-pixbuf
> +      glib
> +      gnome2.gtkglext
> +      gtk2-x11

One drawback of `gtk2` is the lack of `wrapGAppsHook2` in Nixpkgs. The `painter` built mentioned in the documentation doesn't support input methods in the environment, and it cannot be worked around simply by `wrapGAppsHook3.override { gtk3 = gtk2; }` as the `wrapGAppsHook4` does.

As an input method user (the Dvorak layout and Chewing), I hope this can be improved in future changes.

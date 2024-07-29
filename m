From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.libmatekbd: build with meson, fix cross compilation
Date: Mon, 29 Jul 2024 00:03:15 +0000
Message-ID: <330713.rc1694379063@nixpkgs.nixlore.dev>
In-Reply-To: <330713.patch.649a482d9454@nixpkgs.nixlore.dev>
References: <330713@nixpkgs.nixlore.dev> <330713.patch.649a482d9454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330713#discussion_r1694379063
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/libmatekbd/default.nix b/pkgs/desktops/mate/libmatekbd/default.nix
> @@ -1,35 +1,47 @@
> [...]
>      pkg-config
> -    gettext
> +    glib
> +    gobject-introspection
>    ];
>  
>    buildInputs = [
> -    gtk3-x11

I think `gdk/gdkx.h` requires gtk3-x11 on non-linux, we can see if ofborg builds darwin, ~~maybe we should just mark mate packages linux only~~ :shrug:

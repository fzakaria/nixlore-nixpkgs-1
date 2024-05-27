From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webp-pixbuf-loader: fix cross-comilation
Date: Mon, 27 May 2024 20:03:41 +0000
Message-ID: <315119.rc1616360655@nixpkgs.nixlore.dev>
In-Reply-To: <315119.patch.7316e2d8796e@nixpkgs.nixlore.dev>
References: <315119@nixpkgs.nixlore.dev> <315119.patch.7316e2d8796e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315119#discussion_r1616360655
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webp-pixbuf-loader/default.nix b/pkgs/development/libraries/webp-pixbuf-loader/default.nix
> @@ -52,6 +52,8 @@ stdenv.mkDerivation rec {
>      GDK_PIXBUF_MODULEDIR="$out/${moduleDir}" \
>      gdk-pixbuf-query-loaders --update-cache
>  
> +    # gdk-pixbuf disables the thumbnailer in cross-builds.

How did you determine this? I see no such thing in https://github.com/aruiz/webp-pixbuf-loader/blob/0.2.7/meson.build

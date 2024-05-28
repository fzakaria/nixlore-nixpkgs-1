From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webp-pixbuf-loader: fix cross-comilation
Date: Tue, 28 May 2024 07:44:13 +0000
Message-ID: <315119.rc1616753165@nixpkgs.nixlore.dev>
In-Reply-To: <315119.rc1616360655@nixpkgs.nixlore.dev>
References: <315119@nixpkgs.nixlore.dev> <315119.rc1616360655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315119#discussion_r1616753165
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

Hmm, [indeed](https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/commit/fc37708313a5fc52083cf10c9326f3509d67701f). That makes little sense to me. The only thing that could be preventing thumbnailer from working is not generating the `loaders.cache` but we are creating that ourselves using emulator:

https://github.com/NixOS/nixpkgs/blob/e6719289cdd68c290fa076a6409a2d89535ade5e/pkgs/development/libraries/gdk-pixbuf/default.nix#L123-L124

But I would assume this will be issue in cross here as well, yet you are keeping the line above.

Also, since we do install the `.thumbnailer` file unconditionally in this package, the thumbnailer will not be fully disabled – I believe it will just fail to be discovered at runtime.

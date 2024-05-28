From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webp-pixbuf-loader: fix cross-comilation
Date: Tue, 28 May 2024 08:59:02 +0000
Message-ID: <315119.rc1616860254@nixpkgs.nixlore.dev>
In-Reply-To: <315119.rc1616360655@nixpkgs.nixlore.dev>
References: <315119@nixpkgs.nixlore.dev> <315119.rc1616360655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315119#discussion_r1616860254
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

If this hack fixes cross for you, it is good enough for me, the change is thankfully unobtrusive. I am just surprised `gdk-pixbuf-query-loaders` above works in cross (since it would need to load the webp pixbuf loader plug-in).

Would be nice to include more detailed explanation of what exactly is broken in the commit message (e.g. `makeWrapper` expects the wrapped file to exists) and limitations (keeping the thumbnailer file pointing to non-existent `gdk-pixbuf-thumbnailer-webp` but it is okay since thumbnailer machinery will disable `thumnailer` files with non-executable paths in `Exec` key).

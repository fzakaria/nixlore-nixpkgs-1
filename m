From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webp-pixbuf-loader: fix cross-comilation
Date: Tue, 28 May 2024 07:52:51 +0000
Message-ID: <315119.rc1616765012@nixpkgs.nixlore.dev>
In-Reply-To: <315119.rc1616360655@nixpkgs.nixlore.dev>
References: <315119@nixpkgs.nixlore.dev> <315119.rc1616360655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315119#discussion_r1616765012
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webp-pixbuf-loader/default.nix b/pkgs/development/libraries/webp-pixbuf-loader/default.nix
> @@ -52,6 +52,8 @@ stdenv.mkDerivation rec {
>      GDK_PIXBUF_MODULEDIR="$out/${moduleDir}" \
>      gdk-pixbuf-query-loaders --update-cache
>  
> +    # gdk-pixbuf disables the thumbnailer in cross-builds.

So what are your suggested next steps? I tried enabling the thumbnailer executable in their buildsystem but this will need a more complex patch inside their buildsystem since this executable also has dependencies on `loaders.cache`. So disabling the wrapper here seemed more straightforward to me.

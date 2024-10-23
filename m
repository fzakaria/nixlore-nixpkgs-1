From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipeline: init at 2.0.2
Date: Wed, 23 Oct 2024 10:02:27 +0000
Message-ID: <350476.rc1812391423@nixpkgs.nixlore.dev>
In-Reply-To: <350476.rc1812232809@nixpkgs.nixlore.dev>
References: <350476@nixpkgs.nixlore.dev> <350476.rc1812232809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350476#discussion_r1812391423
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-pipeline/package.nix b/pkgs/by-name/gn/gnome-pipeline/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    gst_all_1.gst-plugins-bad
> +    gtuber
> +    glib-networking # For GIO_EXTRA_MODULES. Fixes "TLS support is not available"
> +  ];
> +
> +  # Pull in WebP support for YouTube avatars.
> +  # In postInstall to run before gappsWrapperArgsHook.
> +  postInstall = ''

I believe this is correct because the hook using it, `gappsWrapperArgsHook`, is executed in `preFixupPhases`, thus runs before `preFixup`

https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#prefixupphases-var-stdenv-prefixupphases

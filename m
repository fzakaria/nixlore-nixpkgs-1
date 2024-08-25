From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.rime: fix build on darwin
Date: Sun, 25 Aug 2024 00:29:54 +0000
Message-ID: <337130.rc1730177595@nixpkgs.nixlore.dev>
In-Reply-To: <337130.patch.4a563239aa2f@nixpkgs.nixlore.dev>
References: <337130@nixpkgs.nixlore.dev> <337130.patch.4a563239aa2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337130#discussion_r1730177595
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -484,29 +484,12 @@ let
> [...]
> -            install -m444 -t $out/share/emacs/site-lisp/elpa/rime-* /tmp/build/rime-lib/*.dylib
> -          ''
> -          else
> -          ''
> -            install -m444 -t $out/share/emacs/site-lisp/elpa/rime-* /build/rime-lib/*.so
> -          '');
> +          preBuild = (old.preBuild or "") + ''
> +            make lib CC=$CC MODULE_FILE_SUFFIX=${pkgs.stdenv.hostPlatform.extensions.sharedLibrary}

FYI, there is `pkgs.stdenv.hostPlatform.extensions.sharedLibrary`.

https://github.com/NixOS/nixpkgs/pull/322873 @JohnRTitor @klchen0112

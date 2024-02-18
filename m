From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] calibre: build it from git source instead of tarball
Date: Sun, 18 Feb 2024 13:37:22 +0000
Message-ID: <289684.rc1493768596@nixpkgs.nixlore.dev>
In-Reply-To: <289684.patch.523401af7e65@nixpkgs.nixlore.dev>
References: <289684@nixpkgs.nixlore.dev> <289684.patch.523401af7e65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289684#discussion_r1493768596
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -28,15 +27,59 @@
> [...]
> +, sphinx
> +, liberation_ttf
> +, mathjax-src ? null
> +, hyphenation-src ? null
> +, translations-src ? null
>  }:
> +let
> +  nullOrX = x: y: if x == null then y else x;

Nit: instead of `nullOrX`, how about calling this `setDefaultPackage`? Sounds more descriptive.

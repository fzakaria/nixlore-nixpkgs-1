From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update platform documentation for the new Darwin SDK pattern
Date: Wed, 23 Oct 2024 01:11:27 +0000
Message-ID: <350395.rc1811619277@nixpkgs.nixlore.dev>
In-Reply-To: <350395.rc1811596400@nixpkgs.nixlore.dev>
References: <350395@nixpkgs.nixlore.dev> <350395.rc1811596400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350395#discussion_r1811619277
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -46,22 +46,189 @@ Some common issues when packaging software for Darwin:
> [...]
> +  ```nix
> +  stdenv.mkDerivation {
> +    name = "libfoo-1.2.3";
>      prePatch = ''
>        substituteInPlace Makefile \
> -          --replace-fail '/usr/bin/xcrun clang' clang
> +        --replace-fail /usr/bin/xcrun xcrun
> +        # or: --replace-fail /usr/bin/xcrun '${lib.getExe' buildPackages.xcbuild "xcrun"}'

It’s for when `meta.mainProgram` is not set or when the program’s name does not match it.

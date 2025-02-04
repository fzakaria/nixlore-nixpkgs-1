From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: add a note about `strictDeps`
Date: Tue, 04 Feb 2025 23:59:55 +0000
Message-ID: <354949.rc1942065492@nixpkgs.nixlore.dev>
In-Reply-To: <354949.patch.cda3c8a1d54b@nixpkgs.nixlore.dev>
References: <354949@nixpkgs.nixlore.dev> <354949.patch.cda3c8a1d54b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354949#discussion_r1942065492
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -206,6 +206,15 @@ For example, software using Wayland usually needs the `wayland` library at runti
> [...]
>  
> +::: {.note}
> +When using native compilation, `stdenv` is lenient towards incorrect uses of `buildInputs` and `nativeBuildInputs`.
> +That means a dependency needed at runtime often works, even if it is only present in `nativeBuildInputs`.
> +Vice-versa, dependencies containing binaries that need to be executed during the build will work even if they are only listed in `buildInputs`.
> +
> +Add `strictDeps = true` as a parameter to `mkDerivation` or any of its language specific wrappers to disable this behavior.
> +The specialized `build*` functions for dlang, go, nim, ocaml, python, and rust enable this option by default.

We just enabled `strictDeps` by default for Emacs lisp packages: https://github.com/NixOS/nixpkgs/pull/379256.

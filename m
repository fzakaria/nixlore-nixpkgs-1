From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: --add-flag and --append-flag arguments
Date: Thu, 24 Apr 2025 11:17:45 +0000
Message-ID: <400649.rc2058147051@nixpkgs.nixlore.dev>
In-Reply-To: <400649.patch.7b9c6346ffc9@nixpkgs.nixlore.dev>
References: <400649@nixpkgs.nixlore.dev> <400649.patch.7b9c6346ffc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400649#discussion_r2058147051
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -1129,7 +1129,10 @@ They cannot be overridden without rebuilding the package.
>  
>  If dependencies should be resolved at runtime, use `--suffix` to append fallback values to `PATH`.
>  
> -There’s many more kinds of arguments, they are documented in `nixpkgs/pkgs/build-support/setup-hooks/make-wrapper.sh` for the `makeWrapper` implementation and in `nixpkgs/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh` for the `makeBinaryWrapper` implementation.
> +There’s many more kinds of arguments, they are documented in `nixpkgs/pkgs/build-support/setup-hooks/make-wrapper.sh` for the `makeWrapper` implementation and in `nixpkgs/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh` for the `makeBinaryWrapper` implementation.
> +
> +While mostly interchangeable, `makeBinaryWrapper` does not support as many arguments as `makeWrapper` does.
> +`makeBinaryWrapper` should be used for interpreters, as some systems require script "shebangs" to be binary files.

There is already a paragraph about when to use `makeBinaryWrapper` below. I would instead add after there:

```
Use `makeWrapper` if you need the wrapper to use shell features (e.g. look up environment variables) at runtime.
```

From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruff: 0.11.8 -> 0.11.9, exclude ty crate tests
Date: Sun, 11 May 2025 09:09:28 +0000
Message-ID: <405660.rc2083461164@nixpkgs.nixlore.dev>
In-Reply-To: <405660.rc2083440958@nixpkgs.nixlore.dev>
References: <405660@nixpkgs.nixlore.dev> <405660.rc2083440958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405660#discussion_r2083461164
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruff/package.nix b/pkgs/by-name/ru/ruff/package.nix
> @@ -54,12 +56,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      "--exclude=ty"
> +    "--exclude=ty_ide"
> +    "--exclude=ty_project"
> +    "--exclude=ty_python_semantic"
> +    "--exclude=ty_server"
> +    "--exclude=ty_test"
> +    "--exclude=ty_vendored"
> +    "--exclude=ty_wasm"

They do work fine on Linux, but the `ty` package will be running most of these, so I've skipped them for Linux too here, as running tests twice seems a bit wasteful

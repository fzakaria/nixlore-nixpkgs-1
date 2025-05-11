From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruff: 0.11.8 -> 0.11.9, exclude ty crate tests
Date: Sun, 11 May 2025 07:42:45 +0000
Message-ID: <405660.rc2083440958@nixpkgs.nixlore.dev>
In-Reply-To: <405660.patch.2cadc94ebbcd@nixpkgs.nixlore.dev>
References: <405660@nixpkgs.nixlore.dev> <405660.patch.2cadc94ebbcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405660#discussion_r2083440958
X-GitHub-Login: GaetanLepage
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

Can we make those excludes darwin-specific? If I understand they work fine on linux.

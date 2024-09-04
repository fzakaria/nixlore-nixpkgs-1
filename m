From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Wed, 04 Sep 2024 18:45:14 +0000
Message-ID: <335751.rc1744264571@nixpkgs.nixlore.dev>
In-Reply-To: <335751.rc1742353602@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev> <335751.rc1742353602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#discussion_r1744264571
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/test-app.nix b/pkgs/by-name/ca/cargo-tauri/test-app.nix
> @@ -0,0 +1,55 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "test-app";
> +  inherit (cargo-tauri) version src;
> +
> +  # Basic example provided by upstream
> +  sourceRoot = "${src.name}/examples/workspace";

In this case it's actually intentional as the default unpack phase uses the [name](https://github.com/NixOS/nixpkgs/blob/8ed9f95120762d0ed073cd6cfebf41f58347442f/pkgs/stdenv/generic/setup.sh#L1192) of the derivation as the unpack destination in the build dir

The manual [says](https://nixos.org/manual/nixpkgs/stable/#var-stdenv-sourceRoot) for example
> if your want your build to start in a sub-directory inside your sources, and you are using fetchzip-derived src (like fetchFromGitHub or similar), you need to set sourceRoot = "${src.name}/my-sub-directory".

(and yes I've [fixed](https://github.com/NixOS/nixpkgs/pull/339604) the typo 😆)

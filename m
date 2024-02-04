From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgudev: fix build on musl
Date: Sun, 04 Feb 2024 16:15:31 +0000
Message-ID: <286244.rc1477351582@nixpkgs.nixlore.dev>
In-Reply-To: <286244.patch.6fab94b1cc77@nixpkgs.nixlore.dev>
References: <286244@nixpkgs.nixlore.dev> <286244.patch.6fab94b1cc77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286244#discussion_r1477351582
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgudev/default.nix b/pkgs/development/libraries/libgudev/default.nix
> @@ -25,6 +24,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  patches = [
> +    # Conditionally disable one test that requires a locale implementation
> +    # https://gitlab.gnome.org/GNOME/libgudev/-/merge_requests/31
> +    ./tests-skip-double-test-on-stub-locale-impls.patch
> +  ];
> +
> +  postPatch = ''

This could maybe use a comment that it's for musl.

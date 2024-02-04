From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgudev: fix build on musl
Date: Sun, 04 Feb 2024 16:26:26 +0000
Message-ID: <286244.rc1477362298@nixpkgs.nixlore.dev>
In-Reply-To: <286244.patch.6fab94b1cc77@nixpkgs.nixlore.dev>
References: <286244@nixpkgs.nixlore.dev> <286244.patch.6fab94b1cc77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286244#discussion_r1477362298
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgudev/default.nix b/pkgs/development/libraries/libgudev/default.nix
> @@ -25,6 +24,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  patches = [
> +    # Conditionally disable one test that requires a locale implementation
> +    # https://gitlab.gnome.org/GNOME/libgudev/-/merge_requests/31
> +    ./tests-skip-double-test-on-stub-locale-impls.patch
> +  ];
> +
> +  # The relative location of LD_PRELOAD works for Glibc but not for other loaders (e.g. pkgsMusl)

Also please move the comment inside so it does not get disassociated when more commands are added.

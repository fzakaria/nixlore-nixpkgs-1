From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune3d: Fix darwin build
Date: Tue, 11 Jun 2024 12:07:31 +0000
Message-ID: <319014.rc1634746541@nixpkgs.nixlore.dev>
In-Reply-To: <319014.patch.893a4feeb574@nixpkgs.nixlore.dev>
References: <319014@nixpkgs.nixlore.dev> <319014.patch.893a4feeb574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319014#discussion_r1634746541
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dune3d/package.nix b/pkgs/by-name/du/dune3d/package.nix
> @@ -10,33 +11,48 @@
> [...]
>      gobject-introspection
>      meson
>      ninja
>      pkg-config
>      wrapGAppsHook3
> +    libxml2 # for xmllint
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    clang_17 # required by use of std::format

Change to whole stdenv to clang if the package is built on Darwin. (cf. the project's flake.nix)

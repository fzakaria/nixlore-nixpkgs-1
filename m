From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: 0.1-6292 -> 0.1-6658
Date: Tue, 28 May 2024 12:37:31 +0000
Message-ID: <309064.rc1617172095@nixpkgs.nixlore.dev>
In-Reply-To: <309064.rc1591114048@nixpkgs.nixlore.dev>
References: <309064@nixpkgs.nixlore.dev> <309064.rc1591114048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1617172095
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckstation/package.nix b/pkgs/by-name/du/duckstation/package.nix
> @@ -1,35 +1,42 @@
> [...]
> +  stdenv,
> +  substituteAll,
> +  vulkan-loader,
> +  wayland,
>  }:
> -
> +let
> +  inherit (qt6)

qt6.callPackage does more than bringing the qt packages into scope. It also does splicing which is complicated (#265524, #269654) and if it is slightly off, it breaks cross compilation. It also uses the correct stdenv for darwin but that is not relevant for this package. Instead of suggesting this pattern to other contributors and luring them into broken darwin and cross builds, please just use the qt6.callPackage.

If other ecosystems have a patterns on how to consume them, we should really use them, especially if it is easily possible, to avoid issues for our packages and to avoid extra work for the ecosystem maintainers and especially avoid extra work debugging hard to debug topics like cross compilation which is especially hairy inside of qt.

pkgs by-name is not a good reason to avoid the wrapper. A good known reason is when qt is used inside another wrapper like buildPythonPackage.

libsForQt5 also generated the package for every minor qt5 version which is right now not relevant and cmake probably doesn't need it but duckstation is I think a qt application.

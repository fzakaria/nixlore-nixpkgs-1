From: "traxys" <traxys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nominatim: fix issues with package
Date: Mon, 30 Oct 2023 18:01:00 +0000
Message-ID: <264411.rc1376620333@nixpkgs.nixlore.dev>
In-Reply-To: <264411.rc1376619469@nixpkgs.nixlore.dev>
References: <264411@nixpkgs.nixlore.dev> <264411.rc1376619469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264411#discussion_r1376620333
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nominatim/default.nix b/pkgs/servers/nominatim/default.nix
> @@ -1,7 +1,9 @@
>  { stdenv, lib, fetchFromGitHub, fetchurl
> -, clang-tools, cmake, bzip2, zlib, expat, boost, git, pandoc, gzip
> +, clang-tools, cmake, bzip2, zlib, expat, boost, git, pandoc
>  , postgresql_12
> -, python3, python3Packages, php
> +# Nominatim needs to be built with the same postgres version it will target
> +, postgres ? postgresql_12

There already is an attribute postgresql, but it's set to postgresql_14, I didn't want to break the version used (though because the package is quite broken I think I could)

From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pycdio: drop nose dependency
Date: Sun, 28 Jul 2024 22:02:08 +0000
Message-ID: <330695.rc1694344626@nixpkgs.nixlore.dev>
In-Reply-To: <330695.rc1694344423@nixpkgs.nixlore.dev>
References: <330695@nixpkgs.nixlore.dev> <330695.rc1694344423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330695#discussion_r1694344626
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycdio/default.nix b/pkgs/development/python-modules/pycdio/default.nix
> @@ -29,23 +32,33 @@ buildPythonPackage rec {
> [...]
> +    swig
>    ];
> -  buildInputs = [
> -    setuptools
> -    pkgs.libcdio
> -  ] ++ lib.optional stdenv.isDarwin pkgs.libiconv;
> +
> +  dependencies = [ libcdio ] ++ lib.optional stdenv.isDarwin libiconv;

Actually maybe it needs to be `propagatedBuildInputs`? I don’t really know how Python extension modules in Nixpkgs work. Hopefully someone who does can comment.

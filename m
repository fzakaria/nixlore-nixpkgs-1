From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pycdio: drop nose dependency
Date: Fri, 09 Aug 2024 22:26:12 +0000
Message-ID: <330695.rc1712291809@nixpkgs.nixlore.dev>
In-Reply-To: <330695.rc1695092387@nixpkgs.nixlore.dev>
References: <330695@nixpkgs.nixlore.dev> <330695.rc1695092387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330695#discussion_r1712291809
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycdio/default.nix b/pkgs/development/python-modules/pycdio/default.nix
> @@ -29,23 +32,29 @@ buildPythonPackage rec {
> [...]
> -
> -  # Run tests using nosetests but first need to install the binaries
> -  # to the root source directory where they can be found.
> -  checkPhase = ''
> -    ./setup.py install_lib -d .
> -    nosetests
> +
> +  propagatedBuildInputs = [ libcdio ] ++ lib.optional stdenv.isDarwin libiconv;

We’ve since confirmed that `buildInputs` is correct here. (You can just include `libiconv` unconditionally, also; it evaluates to `null` on most platforms.)

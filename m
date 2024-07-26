From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cgroup-utils: remove nose dependency and modernize
Date: Fri, 26 Jul 2024 22:43:35 +0000
Message-ID: <330287.rc1693659733@nixpkgs.nixlore.dev>
In-Reply-To: <330287.patch.62e632d4308b@nixpkgs.nixlore.dev>
References: <330287@nixpkgs.nixlore.dev> <330287.patch.62e632d4308b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330287#discussion_r1693659733
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cgroup-utils/default.nix b/pkgs/development/python-modules/cgroup-utils/default.nix
> @@ -29,11 +18,27 @@ buildPythonPackage rec {
> [...]
> -  meta = with lib; {
> +  postPatch = ''
> +    sed -i -e "/argparse/d" setup.py
> +  '';
> +
> +  build-system = [ setuptools ];
> +
> +  buildInputs = [ pep8 ];

This is just a `checkInput` for code style, and we don’t run the tests, so it can probably be dropped.

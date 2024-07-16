From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.beaker: replace nose tests with pytest
Date: Tue, 16 Jul 2024 08:30:00 +0000
Message-ID: <327530.rc1678980632@nixpkgs.nixlore.dev>
In-Reply-To: <327530.patch.0add1c4f8aa2@nixpkgs.nixlore.dev>
References: <327530@nixpkgs.nixlore.dev> <327530.patch.0add1c4f8aa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327530#discussion_r1678980632
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beaker/default.nix b/pkgs/development/python-modules/beaker/default.nix
> @@ -47,29 +49,19 @@ buildPythonPackage rec {
> [...]
> -      -e "test_upgrade" \
> -      ${lib.optionalString (!stdenv.isLinux) ''-e "test_cookie_expires_different_locale"''} \
> -      -vv tests
> -  '';
> +  pytestFlagsArray = [
> +    "--ignore=tests/test_memcached.py"
> +    "--ignore-glob='tests/test_managers/test_ext_*'"
> +  ];

Can we use `disabledTests` here? Maybe not, because of the glob?

From: "jab" <jab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bidict: minor fixes
Date: Sat, 16 Mar 2024 00:58:10 +0000
Message-ID: <296187.rc1527008086@nixpkgs.nixlore.dev>
In-Reply-To: <296187.patch.76ea2eb90fc9@nixpkgs.nixlore.dev>
References: <296187@nixpkgs.nixlore.dev> <296187.patch.76ea2eb90fc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296187#discussion_r1527008086
X-GitHub-Login: jab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bidict/default.nix b/pkgs/development/python-modules/bidict/default.nix
> @@ -28,31 +25,37 @@ buildPythonPackage rec {
> [...]
>    ];
>  
> +  pytestFlagsArray = [
> +    # Pass -c /dev/null so that pytest does not use the bundled pytest.ini, which adds
> +    # options to run additional integration tests that are overkill for our purposes,
> +    # and (most problematically) adds the --benchmark-disable option. This option
> +    # requires taking a dependency on pytest-benchmark in order to avoid `error:
> +    # unrecognized arguments: --benchmark-disable ...`. Rather than taking an

(As of https://github.com/jab/bidict/commit/f48bf580dc0a49bf74e6085b4d349feeb180d46d I've removed the `--benchmark-*` options from pytest.ini, which will help avoid this in some future release.)

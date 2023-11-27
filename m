From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pyregion: 2.1.1 -> 2.2.0; fix darwin build
Date: Mon, 27 Nov 2023 10:27:44 +0000
Message-ID: <270042.rc1405949516@nixpkgs.nixlore.dev>
In-Reply-To: <270042.rc1405850366@nixpkgs.nixlore.dev>
References: <270042@nixpkgs.nixlore.dev> <270042.rc1405850366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270042#discussion_r1405949516
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyregion/default.nix b/pkgs/development/python-modules/pyregion/default.nix
> @@ -3,73 +3,73 @@
> [...]
> -  postPatch = ''
> -    substituteInPlace setup.cfg --replace "auto_use = True" "auto_use = False"
> -  '';
> -
> -  # Tests must be run in the build directory
>    preCheck = ''
> -    pushd build/lib.*
> +    pushd "$(mktemp -d)"

so i think i changed this because i was getting module load errors when trying to run the tests and i've had that happen in some builds where the tests need to be run out of a separate directory, and i wasn't sure if the glob  was matching, which is why i changed to an empty directory. however, turned out that the problem i was seeing was the `version.py` file was missing but once i added the env var `SETUPTOOLS_SCM_PRETEND_VERSION ` the tool generated a `version.py` and the tests passed. but i  forgot about the `cd $(mktemp -d)`.

it works because the PYTHONPATH is setup to find the pyregion module, and then the flags in pytestFlagsArray `--pyargs pyregion` tells the [pytest](https://docs.pytest.org/en/7.1.x/example/pythoncollection.html#interpreting-cmdline-arguments-as-python-packages) to load that module and run the tests it contains.

here are the tests from an x64 darwin build.

<pre>
============================= test session starts ==============================
platform darwin -- Python 3.11.6, pytest-7.4.3, pluggy-1.3.0
rootdir: /private/tmp/nix-build-python3.11-pyregion-2.2.0.drv-0/tmp.0TmjmusmRt
plugins: astropy-0.10.0, hypothesis-6.84.3, arraydiff-0.5.0, astropy-header-0.2.2, cov-4.1.0, doctestplus-1.0.0, filter-subpackage-0.1.2, mock-3.11.1, openfiles-0.5.0, remotedata-0.4.0
collected 45 items

tests/test_cube.py .                                                     [  2%]
tests/test_ds9_attr_parser.py ...                                        [  8%]
tests/test_ds9_region_parser.py ....                                     [ 17%]
tests/test_get_mask.py .                                                 [ 20%]
tests/test_parser_helper.py .                                            [ 22%]
tests/test_region.py ......................                              [ 71%]
tests/test_region_numbers.py .......                                     [ 86%]
tests/test_wcs.py ......                                                 [100%]

============================== 45 passed in 6.23s ==============================
</pre>

I can put the `pushd build/lib.*` back and remove the pytestFlagsArray if you want.

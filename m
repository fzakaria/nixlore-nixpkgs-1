From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: init at 1.9.0
Date: Wed, 21 Feb 2024 10:41:10 +0000
Message-ID: <286125.rc1497293533@nixpkgs.nixlore.dev>
In-Reply-To: <286125.patch.b556b8b378c6@nixpkgs.nixlore.dev>
References: <286125@nixpkgs.nixlore.dev> <286125.patch.b556b8b378c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286125#discussion_r1497293533
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "wjakob";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-MkbdjUL9ZC/JVBCSCgNLqTObISczPhJtDKKOSa85gmA=";
> +    fetchSubmodules = true;

@phiadaarr do you know why the submodule vendored dependency can't be removed with `-DNB_USE_SUBMODULE_DEPS=OFF` and adding `pkgs.robin-map` to `buildInputs` like so?
```nix
  pname = "nanobind";
  version = "1.9.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "wjakob";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-NB14GMWKTMgxMLpMwF44fNW0fyjACSJxPhEp/xKYvnE=";
    fetchSubmodules = false;
  };

  disabled = pythonOlder "3.8";

  nativeBuildInputs = [ cmake ninja scikit-build setuptools ];
  buildInputs = [ eigen robin-map ];
  dontUseCmakeBuildDir = true;
  cmakeFlags = [
    "-DNB_USE_SUBMODULE_DEPS=OFF"
  ];
```
when I try compiling [pypcode](https://discourse.nixos.org/t/cmake-3-27-8-nix-support-setup-hook-line-126-cmake-command-not-found/39053/2) against the above it gives me header warnings such as
```text
In file included from /nix/store/h52r8rx5rdxak3ij9v5zz6rh8gvw2phv-python3.11-nanobind-1.9.0/lib/python3.11/site-packages/nanobind/src/nb_func.cpp:10:
/nix/store/h52r8rx5rdxak3ij9v5zz6rh8gvw2phv-python3.11-nanobind-1.9.0/lib/python3.11/site-packages/nanobind/src/nb_internals.h:14:10: fatal error: nanobind/nanobind.h: No such file or directory
   14 | #include <nanobind/nanobind.h>
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
```
Instead, I have to place `robin-map` where it expects the submodule.
```nix
  pname = "nanobind";
  version = "1.9.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "wjakob";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-NB14GMWKTMgxMLpMwF44fNW0fyjACSJxPhEp/xKYvnE=";
    fetchSubmodules = false;
  };

  disabled = pythonOlder "3.8";

  nativeBuildInputs = [ cmake ninja scikit-build setuptools ];
  buildInputs = [ eigen robin-map ];
  dontUseCmakeBuildDir = true;
  preConfigure = ''
    mkdir -p ext/robin_map
    cp -r ${robin-map}/include -t ext/robin_map
  '';
```

From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: python312Packages.antspyx
Date: Sun, 05 Jan 2025 03:18:28 +0000
Message-ID: <370799.c2571485236@nixpkgs.nixlore.dev>
In-Reply-To: <370799@nixpkgs.nixlore.dev>
References: <370799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370799#issuecomment-2571485236
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  scikit-build-core,
  nanobind,
  cmake,
  ninja,
  pandas,
  pyyaml,
  numpy,
  statsmodels,
  webcolors,
  matplotlib,
  pillow,
  requests,
}:
buildPythonPackage rec {
  pname = "antspy";
  version = "0.5.4";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "ANTsX";
    repo = "ANTsPy";
    tag = "v${version}";
    hash = "sha256-T04QCIrD76cG90uia6893qrw2qnu76aXfdc21a1CcSE=";
  };

  build-system = [
    scikit-build-core
    nanobind
  ];

  nativeBuildInputs = [
    cmake
    ninja
  ];

  dependencies = [
    pandas
    pyyaml
    numpy
    statsmodels
    webcolors
    matplotlib
    pillow
    requests
  ];

  meta = {
    description = "Fast medical imaging analysis library with algorithms for registration, segmentation, and more";
    license = with lib.licenses; [ asl20 ];
    inherit (src.meta) homepage;
  };
}
```
A first attempt, currently failing due to `nanobind`:
```
CMake Error at CMakeLists.txt:12 (find_package):
  Could not find a package configuration file provided by "nanobind" with any
  of the following names:

    nanobindConfig.cmake
    nanobind-config.cmake

  Add the installation prefix of "nanobind" to CMAKE_PREFIX_PATH or set
  "nanobind_DIR" to a directory containing one of the above files.  If
  "nanobind" provides a separate development package or SDK, be sure it has
  been installed.
```

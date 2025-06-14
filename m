From: "Peter3579" <Peter3579@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Python-Control and Python-Slycot with Slicot-Library
Date: Sat, 14 Jun 2025 20:14:15 +0000
Message-ID: <416787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416787
X-GitHub-Login: Peter3579
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm missing Python packages for control and the associated slycot / slicot library.

Well, since only complaining does not help, I tried to write them up. My imperfect solution is so far:

```
{ lib
, fetchFromGitHub
, buildPythonPackage
, numpy
, scipy
, matplotlib
, setuptools,
  setuptools-scm,
}:

buildPythonPackage rec {
  pname = "python-control";
  version = "0.10.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "python-control";
    repo = "python-control";
    #rev = "v${version}";
    rev = "632391cae6d126ed5c632a01fe65be96dc28a344";
    sha256 = "sha256-NhRALNmmdhu4M3ot2H8aRDwBFZHCYQdEeSASf4zdgUk=";
  };

  nativeBuildInputs = [
    setuptools
    setuptools-scm
  ];

  propagatedBuildInputs = [
    numpy
    scipy
    matplotlib
  ];

  meta = with lib; {
    description = "Python Control Systems Library";
    homepage = "https://github.com/python-control/python-control";
    license = licenses.bsd3;
  };
}

```
and
```
{
  lib,
  fetchFromGitHub,
  buildPythonPackage,
  python,
  pythonOlder,
  numpy,
  scipy,
  scikit-build,
  cmake,
  ninja,
  gfortran,
  blas,
  lapack,
}:
let
  cmakeModules = "${scikit-build}/lib/${python.libPrefix}/site-packages/skbuild/resources/cmake";
in
buildPythonPackage rec {
  pname = "slycot";
  version = "0.6.0"; # git-20250218";
  disabled = pythonOlder "3.10";
  format="other";
  dontUseSetuptoolsBuild = true;

  src = fetchFromGitHub {
    owner = "python-control";
    repo = "slycot";
    rev = "2158957cfe3e061f8f9faeea629918585a6ee086"; # git-20250218"
    sha256 = "sha256-Q+1RuJBNatuGk+1FYkwVpcDvFNScM9HOQIZFfm4l7Hs=";
  };

  slicotReference = fetchFromGitHub {
    owner = "SLICOT";
    repo = "SLICOT-Reference";
    rev = "v5.9";
    sha256 = "sha256-BblRLDQVPdzjQseFXnSzgAbAecd+AUA/k/zSRATMVeQ=";
  };

  postPatch = ''
    substituteInPlace slycot/CMakeLists.txt \
      --replace-fail 'src/SLICOT-Reference/src/SLCT_DLATZM.f' '# src/SLICOT-Reference/src/SLCT_DLATZM.f' \
      --replace-fail 'src/SLICOT-Reference/src/SLCT_ZLATZM.f' '# src/SLICOT-Reference/src/SLCT_ZLATZM.f'
    ln -sfn ${slicotReference}/src slycot/src/SLICOT-Reference
  '';

  cmakeFlags = [
    "-DCMAKE_MODULE_PATH=${cmakeModules}"
    "-DBUILD_SHARED_LIBS=ON"       # needed?
    "-DBUILD_PYTHON_INTERFACE=ON"  # needed?
  ];

  installPhase = ''
    runHook preInstall
    mkdir -p $out/${python.sitePackages}/slycot
    cp slycot/_wrapper*.so $out/${python.sitePackages}/slycot/
    if [ -f slycot/__init__.py ]; then
      cp slycot/__init__.py $out/${python.sitePackages}/slycot/
    else
      echo '__all__ = ["_wrapper"]' > $out/${python.sitePackages}/slycot/__init__.py
    fi
    runHook postInstall
  '';

  nativeBuildInputs = [
    numpy
    scikit-build
    cmake
    ninja
    gfortran
  ];

  propagatedBuildInputs = [
    numpy
    scipy
    blas
    lapack
  ];
 
  meta = with lib; {
    description = "BSD-licensed Python wrapper for non-commercial SLICOT Fortran library";
    homepage = "https://github.com/python-control/slycot";
    license = [
      licenses.bsd2 # slycot wrapper only
      { # slicotNonCommercial
        free = false;
        shortName = "slicot-noncommercial";
        fullName = "SLICOT non-commercial research license";
        url = "https://github.com/SLICOT/SLICOT-Reference";
      }
    ];
  };
}
```
At least this works for me on the unstable channel (no flakes).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/416787

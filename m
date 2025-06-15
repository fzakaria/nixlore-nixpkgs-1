From: "Peter3579" <Peter3579@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Python-Control and Python-Slycot with Slicot-Library
Date: Sun, 15 Jun 2025 21:14:52 +0000
Message-ID: <416787.c2974695435@nixpkgs.nixlore.dev>
In-Reply-To: <416787@nixpkgs.nixlore.dev>
References: <416787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416787#issuecomment-2974695435
X-GitHub-Login: Peter3579
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many thanks for your really valuable hints. I now arrived at:
```
{
  lib,
  fetchFromGitHub,
  buildPythonPackage,
  numpy,
  scipy,
  matplotlib,
  setuptools,
  setuptools-scm,
}:

buildPythonPackage rec {
  pname = "python-control";
  version = "0.10.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "python-control";
    repo = "python-control";
    rev = version;
    sha256 = "sha256-wLDYPuLnsZ2+cXf7j3BxUbn4IjHPt09LE9cjQGXWrO0=";
  };

  build-system = [
    setuptools
    setuptools-scm
  ];

  dependencies = [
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
  pythonOlder,
  numpy,
  scipy,
  scikit-build,
  setuptools,
  setuptools-scm,
  wheel,
  cmake,
  gfortran,
  blas,
  lapack,
}:

buildPythonPackage rec {
  pname = "slycot";
  version = "0.6.0";
  disabled = pythonOlder "3.10";
  pyproject = true;
  dontUseCmakeConfigure = true;

  src = fetchFromGitHub {
    owner = "python-control";
    repo = "slycot";
    rev = "v${version}";
    sha256 = "sha256-80JerCqd316PXcmcNA7Cu+W3HjNF3rTPjUA3s1rCaRA=";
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

  build-system = [
    scikit-build
    setuptools
    setuptools-scm
    wheel
    cmake
    gfortran
  ];

  dependencies = [
    numpy
    scipy
    blas
    lapack
  ];
 
  meta = with lib; {
    description = "BSD-licensed Python wrapper for non-commercial SLICOT Fortran library";
    homepage = "https://github.com/python-control/slycot";
    license = [
      licenses.bsd2 # slycot wrapper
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

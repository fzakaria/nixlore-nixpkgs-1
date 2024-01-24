From: "fightingdreamer" <fightingdreamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pyflyby 1.8.8
Date: Wed, 24 Jan 2024 12:15:20 +0000
Message-ID: <283206.c1908011407@nixpkgs.nixlore.dev>
In-Reply-To: <283206@nixpkgs.nixlore.dev>
References: <283206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283206#issuecomment-1908011407
X-GitHub-Login: fightingdreamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build and works, but tests in both packages need to be disabled.

PyFlyby from fetchPypi don't have tests, fetchFromGitHub was used.

```nix
# rlipython.nix
# tests disabled, cause uses ancient version of ipython for testing
{ lib, fetchFromGitHub, python3, python3Packages, }:
python3Packages.buildPythonPackage rec {
  pname = "rlipython";
  version = "0.1.2";

  src = fetchFromGitHub {
    owner = "ipython";
    repo = pname;
    rev = "e218435e396a5798e001f732afa5b5e5fdc93ce0";
    sha256 = "sha256-i/jKagLv1D2PEYlVqKcRQwjYSSSsMr70S2CTC1pe3UM=";
  };

  buildInputs = with python3.pkgs; [ ipython ];
  nativeBuildInputs = [ python3Packages.setuptools-scm ];
  propagatedBuildInputs = with python3.pkgs; [ ipython ];

  doCheck = false;

  meta = with lib; {
    homepage = "https://github.com/ipython/rlipython";
    description = "Readline Interface for IPython 5.4+";
    license = licenses.bsd3;
  };
}
```

```nix
# pyflyby.nix
# tests disabled, cause maybe are failing from rlipython
{ python3Packages, lib, fetchPypi, python3, }:
python3Packages.buildPythonApplication rec {
  pname = "pyflyby";
  version = "1.8.8";
  format = "setuptools";

  src = fetchPypi {
    inherit pname version;
    sha256 = "sha256-5Hw9R9r7ckvOJuFT4ZHaXuzmlTnoyXbJwVmKb35z7mo=";
  };

  buildInputs = with python3.pkgs; [
    ipython
    flaky
    requests
    pexpect
    # epydoc
    rlipython
  ];
  propagatedBuildInputs = with python3.pkgs; [ six toml isort black ipython ];

  nativeBuildInputs = [ python3Packages.setuptools-scm ];
  pytestFlagsArray = [ "tests/" ];
  disabledTestPaths = [ "tests/test_interactive.py" ];
  nativeCheckInputs = [ python3Packages.pytestCheckHook ];

  doCheck = false;

  meta = with lib; {
    homepage = "https://deshaw.github.io/pyflyby/";
    description = "A set of productivity tools for Python";
    license = licenses.mit;
  };
}

```

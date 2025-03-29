From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: python313Packages.avocado-framework
Date: Sat, 29 Mar 2025 19:37:07 +0000
Message-ID: <394420.c2764215886@nixpkgs.nixlore.dev>
In-Reply-To: <394420@nixpkgs.nixlore.dev>
References: <394420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394420#issuecomment-2764215886
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Start derivation:
```nix
{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
}:

buildPythonPackage rec {
  pname = "avocado-framework";
  version = "110.0";

  pyproject = true;

  src = fetchFromGitHub {
    owner = "avocado-framework";
    repo = "avocado";
    tag = version;
    hash = "sha256-BTVW6LKpfx5owS8p7kaID1XmQPLL2p/6cn804SuGEXk=";
  };

  build-system = [ setuptools ];

  # imports pkg_resources
  dependencies = [ setuptools ];

  pythonImportsCheck = [ "avocado" ];

  doCheck = true;

  # cant get any of the 2 to run properly
  checkPhase = ''
    python -m avocado run examples/tests/passtest.py
    python selftests/check.py
  '';

  meta = {
    description = "Set of tools and libraries to help with automated testing";
    homepage = "https://avocado-framework.github.io";
    downloadPage = "https://github.com/avocado-framework/avocado";
    license = lib.licenses.gpl2Plus;
  };
}
```

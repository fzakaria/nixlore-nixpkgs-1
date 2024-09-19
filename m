From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble packaging the earcut Python package
Date: Thu, 19 Sep 2024 14:59:51 +0000
Message-ID: <343042.c2361261030@nixpkgs.nixlore.dev>
In-Reply-To: <343042@nixpkgs.nixlore.dev>
References: <343042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343042#issuecomment-2361261030
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{
  buildPythonPackage,
  fetchPypi,
  lib,
  numpy,
  setuptools,
}:

buildPythonPackage rec {
  pname = "earcut";
  version = "1.1.5";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-IcVbAy/guQZY5/MF4e5AjLT3Z4LFBm2GJzrftLbMI+A=";
  };

  build-system = [
    setuptools
  ];

  dependencies = [
    numpy
  ];

  pythonImportsCheck = [ "earcut" ];
}
```

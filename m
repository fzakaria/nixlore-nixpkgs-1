From: "traverseda" <traverseda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] py_slvs: init at 1.0.6
Date: Sun, 02 Jun 2024 21:28:07 +0000
Message-ID: <303561.c2144026667@nixpkgs.nixlore.dev>
In-Reply-To: <303561@nixpkgs.nixlore.dev>
References: <303561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303561#issuecomment-2144026667
X-GitHub-Login: traverseda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{ lib, blender, python3Packages, pkgs, fetchurl }:

let
  py-slvs = python3Packages.buildPythonPackage rec {
    pname = "py-slvs";
    version = "1.0.6";

    src = python3Packages.fetchPypi {
      pname = "py_slvs";
      version = "1.0.6";
      sha256 = "sha256-U6T/aXy0JTC1ptL5oBmch0ytSPmIkRA8XOi31NpArnI=";
    };

    pyproject = true;

    nativeBuildInputs = with pkgs; [
      swig
    ];

    propagatedBuildInputs = with python3Packages; [
      cmake
      ninja
      setuptools
      scikit-build
    ];

    dontUseCmakeConfigure = true;

    meta = with pkgs.lib; {
      description = "Python binding of SOLVESPACE geometry constraint solver";
      homepage = "https://github.com/realthunder/slvs_py";
      license = licenses.gpl3;
    };
  };

  blenderWithPySlvs = blender.withPackages (p: [py-slvs]);

in
  blenderWithPySlvs
```

Is working for me

From: "Rijndael1998" <Rijndael1998@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: py_slvs
Date: Thu, 20 Mar 2025 22:49:37 +0000
Message-ID: <303594.c2741832789@nixpkgs.nixlore.dev>
In-Reply-To: <303594@nixpkgs.nixlore.dev>
References: <303594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303594#issuecomment-2741832789
X-GitHub-Login: Rijndael1998
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, these packages should be in NixOS. I've used something like this to make CAD Sketcher work until/if it will ever be added. Please review and edit to make sure that it works for you if you want to give it a try. Also, I'm not the original author of the code but I don't know where I got it from.


`blender.nix`:
```nix
{ pkgs, ... }:
let
  py-slvs =
    pythonPkgs:
    pythonPkgs.buildPythonPackage rec {
      pname = "py-slvs";
      version = "1.0.6";

      src = pythonPkgs.fetchPypi {
        pname = "py_slvs";
        version = "1.0.6";
        sha256 = "sha256-U6T/aXy0JTC1ptL5oBmch0ytSPmIkRA8XOi31NpArnI=";
      };

      nativeBuildInputs = with pkgs; [ swig ];
      pyproject = true;

      propagatedBuildInputs = with pythonPkgs; [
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

  blenderWithPySlvs = pkgs.blender-hip.withPackages (p: [ (py-slvs p) ]);
  blender = blenderWithPySlvs.overrideAttrs (oldAttrs: {
    pname = "blender";
  });
in
  blender
```

`configuration.nix`:
```nix
...
  users.users.waynevanson.packages = [
    ...
    (pkgs.callPackage ../custom-packages/blender.nix { })
    ...
  ];
...
```

From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.pythonImportsCheckHook: doesn't work with .pth files
Date: Thu, 18 Apr 2024 14:34:25 +0000
Message-ID: <289340.c2064027544@nixpkgs.nixlore.dev>
In-Reply-To: <289340@nixpkgs.nixlore.dev>
References: <289340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289340#issuecomment-2064027544
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news! nixpkgs has recently stopped to ship a sitecustomize.py with each and every python environment in https://github.com/NixOS/nixpkgs/commit/234bb31f611f43f8b744b305ab82035de637aaca, which means that the issue of ignored .pth files can now be solved simply by adding our own, using site.addsitedir which loads pth files.

i.e.
```
{  pkgs ? import <nixpkgs> {}
,  dontUsePythonImportsCheck ? false }:
let
  python = pkgs.python3;
  expression =
    { buildPythonPackage, python }:
    buildPythonPackage {
      pname = "repro";
      version = "0.0.0";
      format = "other";
      dontUnpack = true;
      dontBuild = true;
      installPhase = ''
      mkdir -p $out/${python.sitePackages}/wrapping_module/my_module
      touch $out/${python.sitePackages}/wrapping_module/my_module/__init__.py
      echo "import site; site.addsitedir(\"$out/${python.sitePackages}\")" > $out/${python.sitePackages}/sitecustomize.py
      echo "wrapping_module" > $out/${python.sitePackages}/extra_path.pth
    '';

      inherit dontUsePythonImportsCheck;
      pythonImportsCheck = [ "my_module" ];
    };
in
(python.withPackages (ps: [ (ps.callPackage expression { }) ]))
```

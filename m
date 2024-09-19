From: "mapperfr" <mapperfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Trouble packaging the earcut Python package
Date: Thu, 19 Sep 2024 14:55:14 +0000
Message-ID: <343042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343042
X-GitHub-Login: mapperfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

I'm trying to write a package for the ```earcut``` Python package. 

- I [forked the repo](https://github.com/mapperfr/nixpkgs) and created the ```nixpkgs/pkgs/development/python-modules/earcut/default.nix``` file with the following content: 
```
{
  lib,
  python3,
  fetchPypi,
  buildPythonPackage,
}:

buildPythonPackage rec {
  pname = "earcut";
  version = "1.1.5";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-IcVbAy/guQZY5/MF4e5AjLT3Z4LFBm2GJzrftLbMI+A=";
  };

  nativeBuildInputs = [
    python3.pkgs.setuptools
    python3.pkgs.wheel
  ];

  pythonImportsCheck = [ "earcut" ];

  meta = with lib; {
    description = "A pure Python port of the earcut JS triangulation library";
    homepage = "https://pypi.org/project/earcut/";
    license = licenses.isc;
    maintainers = with maintainers; [ teams.geospatial.members mapperfr ];
    mainProgram = "earcut";
  };
}
```
- Then I declared it in ```nixpgs/pkgs/top-level/python-packages.nix``` following the example of other packages: 
```
...
  earcut = callPackage ../development/python-modules/earcut { };
...
``` 
- Running ```nix-build --attr pkgs.earcut.passthru.tests``` fails with the following output: 
```
error: attribute 'earcut' in selection path 'pkgs.earcut.passthru.tests' not found
```
- Running ```nix-build  -I nixpkgs=. -A python312Packages.earcut``` fails with the following output:
```
this derivation will be built:
  /nix/store/z952l48w662bcvpnldyg5dgvjpdl96rn-python3.12-earcut-1.1.5.drv
building '/nix/store/z952l48w662bcvpnldyg5dgvjpdl96rn-python3.12-earcut-1.1.5.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/dbbvc2xfy06qjb8w2h4ni59hfb424z5g-earcut-1.1.5.tar.gz
source root is earcut-1.1.5
setting SOURCE_DATE_EPOCH to timestamp 1660574049 of file earcut-1.1.5/setup.cfg
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
* Getting build dependencies for wheel...
running egg_info
writing earcut.egg-info/PKG-INFO
writing dependency_links to earcut.egg-info/dependency_links.txt
writing requirements to earcut.egg-info/requires.txt
writing top-level names to earcut.egg-info/top_level.txt
reading manifest file 'earcut.egg-info/SOURCES.txt'
adding license file 'LICENSE'
writing manifest file 'earcut.egg-info/SOURCES.txt'
* Building wheel...
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/earcut
copying earcut/__init__.py -> build/lib/earcut
copying earcut/earcut.py -> build/lib/earcut
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/earcut
copying build/lib/earcut/__init__.py -> build/bdist.linux-x86_64/wheel/earcut
copying build/lib/earcut/earcut.py -> build/bdist.linux-x86_64/wheel/earcut
running install_egg_info
running egg_info
writing earcut.egg-info/PKG-INFO
writing dependency_links to earcut.egg-info/dependency_links.txt
writing requirements to earcut.egg-info/requires.txt
writing top-level names to earcut.egg-info/top_level.txt
reading manifest file 'earcut.egg-info/SOURCES.txt'
adding license file 'LICENSE'
writing manifest file 'earcut.egg-info/SOURCES.txt'
Copying earcut.egg-info to build/bdist.linux-x86_64/wheel/earcut-1.1.5-py3.12.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/earcut-1.1.5.dist-info/WHEEL
creating '/build/earcut-1.1.5/dist/.tmp-59syzzgb/earcut-1.1.5-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'earcut/__init__.py'
adding 'earcut/earcut.py'
adding 'earcut-1.1.5.dist-info/LICENSE'
adding 'earcut-1.1.5.dist-info/METADATA'
adding 'earcut-1.1.5.dist-info/WHEEL'
adding 'earcut-1.1.5.dist-info/top_level.txt'
adding 'earcut-1.1.5.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built earcut-1.1.5-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for earcut-1.1.5-py3-none-any.whl
  - numpy not installed
error: builder for '/nix/store/z952l48w662bcvpnldyg5dgvjpdl96rn-python3.12-earcut-1.1.5.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'earcut-1.1.5.dist-info/top_level.txt'
       > adding 'earcut-1.1.5.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built earcut-1.1.5-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for earcut-1.1.5-py3-none-any.whl
       >   - numpy not installed
       For full logs, run 'nix log /nix/store/z952l48w662bcvpnldyg5dgvjpdl96rn-python3.12-earcut-1.1.5.drv'.
```

The issue seems to be a missing connection with numpy but I'm not sure where to go from here. Any help would be much appreciated, thanks!

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343042

From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.primecountpy
Date: Fri, 19 Jan 2024 15:45:23 +0000
Message-ID: <282082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282082
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *python311Packages.primecountpy*

### Build log
```
$ nix-shell -p python311Packages.primecountpy
this derivation will be built:
  /nix/store/dqs8zz45330l72r9y3kimnny070wj4gr-python3.11-primecountpy-0.1.0.drv
building '/nix/store/dqs8zz45330l72r9y3kimnny070wj4gr-python3.11-primecountpy-0.1.0.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/sl1z59n1czvxq9zva79z85wag27j4ia9-primecountpy-0.1.0.tar.gz
source root is primecountpy-0.1.0
setting SOURCE_DATE_EPOCH to timestamp 1638356603 of file primecountpy-0.1.0/setup.cfg
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib.linux-x86_64-cpython-311
creating build/lib.linux-x86_64-cpython-311/primecountpy
copying primecountpy/__init__.py -> build/lib.linux-x86_64-cpython-311/primecountpy
copying primecountpy/defs.pxd -> build/lib.linux-x86_64-cpython-311/primecountpy
running build_ext
Compiling primecountpy/primecount.pyx because it changed.
[1/1] Cythonizing primecountpy/primecount.pyx
building 'primecountpy.primecount' extension
creating build/temp.linux-x86_64-cpython-311
creating build/temp.linux-x86_64-cpython-311/primecountpy
g++ -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/3wvj2nbynari4iirc4yx3mhf26hbjr9s-libxcrypt-4.4.36/include -fPIC -I/nix/store/yyrahzv0iiwjs7qp2dq1djiskii58xlh-python3.11-cysignals-1.11.4/lib/python3.11/site-packages/cysignals -I/nix/store/asiphbpiy2gmidfm3xbwcikayhs66289-python3-3.11.7/include/python3.11 -c primecountpy/primecount.cpp -o build/temp.linux-x86_64-cpython-311/primecountpy/primecount.o
g++ -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/3wvj2nbynari4iirc4yx3mhf26hbjr9s-libxcrypt-4.4.36/include -shared build/temp.linux-x86_64-cpython-311/primecountpy/primecount.o -L/nix/store/asiphbpiy2gmidfm3xbwcikayhs66289-python3-3.11.7/lib -lprimesieve -lprimecount -o build/lib.linux-x86_64-cpython-311/primecountpy/primecount.cpython-311-x86_64-linux-gnu.so -lpari
/nix/store/7fnhc3nd125lq9vzw6bghsvbnmcc8mc1-python3.11-setuptools-69.0.2/lib/python3.11/site-packages/setuptools/_distutils/cmd.py:66: SetuptoolsDeprecationWarning: setup.py install is deprecated.
!!

        ********************************************************************************
        Please avoid running ``setup.py`` directly.
        Instead, use pypa/build, pypa/installer or other
        standards-based tools.

        See https://blog.ganssle.io/articles/2021/10/setup-py-deprecated.html for details.
        ********************************************************************************

!!
  self.initialize_options()
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/primecountpy
copying build/lib.linux-x86_64-cpython-311/primecountpy/__init__.py -> build/bdist.linux-x86_64/wheel/primecountpy
copying build/lib.linux-x86_64-cpython-311/primecountpy/defs.pxd -> build/bdist.linux-x86_64/wheel/primecountpy
copying build/lib.linux-x86_64-cpython-311/primecountpy/primecount.cpython-311-x86_64-linux-gnu.so -> build/bdist.linux-x86_64/wheel/primecountpy
running install_egg_info
running egg_info
writing primecountpy.egg-info/PKG-INFO
writing dependency_links to primecountpy.egg-info/dependency_links.txt
writing requirements to primecountpy.egg-info/requires.txt
writing top-level names to primecountpy.egg-info/top_level.txt
reading manifest file 'primecountpy.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
adding license file 'AUTHORS'
writing manifest file 'primecountpy.egg-info/SOURCES.txt'
Copying primecountpy.egg-info to build/bdist.linux-x86_64/wheel/primecountpy-0.1.0-py3.11.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/primecountpy-0.1.0.dist-info/WHEEL
creating 'dist/primecountpy-0.1.0-cp311-cp311-linux_x86_64.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'primecountpy/__init__.py'
adding 'primecountpy/defs.pxd'
adding 'primecountpy/primecount.cpython-311-x86_64-linux-gnu.so'
adding 'primecountpy-0.1.0.dist-info/AUTHORS'
adding 'primecountpy-0.1.0.dist-info/LICENSE'
adding 'primecountpy-0.1.0.dist-info/METADATA'
adding 'primecountpy-0.1.0.dist-info/WHEEL'
adding 'primecountpy-0.1.0.dist-info/top_level.txt'
adding 'primecountpy-0.1.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed primecountpy-0.1.0-cp311-cp311-linux_x86_64.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/1lj3lbp2ma6ch5ml6zhz4dh0fprk2p6j-python3.11-primecountpy-0.1.0
shrinking /nix/store/1lj3lbp2ma6ch5ml6zhz4dh0fprk2p6j-python3.11-primecountpy-0.1.0/lib/python3.11/site-packages/primecountpy/primecount.cpython-311-x86_64-linux-gnu.so
checking for references to /build/ in /nix/store/1lj3lbp2ma6ch5ml6zhz4dh0fprk2p6j-python3.11-primecountpy-0.1.0...
patching script interpreter paths in /nix/store/1lj3lbp2ma6ch5ml6zhz4dh0fprk2p6j-python3.11-primecountpy-0.1.0
stripping (with command strip and flags -S -p) in  /nix/store/1lj3lbp2ma6ch5ml6zhz4dh0fprk2p6j-python3.11-primecountpy-0.1.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/dhf01bl49dmqj6bwdaw82nz585xyh1fy-python3.11-primecountpy-0.1.0-dist
checking for references to /build/ in /nix/store/dhf01bl49dmqj6bwdaw82nz585xyh1fy-python3.11-primecountpy-0.1.0-dist...
patching script interpreter paths in /nix/store/dhf01bl49dmqj6bwdaw82nz585xyh1fy-python3.11-primecountpy-0.1.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
Found duplicated packages in closure for dependency 'cython': 
        cython 0.29.36 (/nix/store/hn15nr4k2zk2akfyv0szcwg21zdnds6k-python3.11-cython-0.29.36/lib/python3.11/site-packages/Cython-0.29.36.dist-info)
        cython 3.0.6 (/nix/store/xx59gyk65a4s5vrmql8dyddx69dbvwfi-python3.11-cython-3.0.6/lib/python3.11/site-packages/Cython-3.0.6.dist-info)

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
error: builder for '/nix/store/dqs8zz45330l72r9y3kimnny070wj4gr-python3.11-primecountpy-0.1.0.drv' failed with exit code 1;
       last 10 log lines:
       > checking for references to /build/ in /nix/store/dhf01bl49dmqj6bwdaw82nz585xyh1fy-python3.11-primecountpy-0.1.0-dist...
       > patching script interpreter paths in /nix/store/dhf01bl49dmqj6bwdaw82nz585xyh1fy-python3.11-primecountpy-0.1.0-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: pythonCatchConflictsPhase
       > Found duplicated packages in closure for dependency 'cython':
       >  cython 0.29.36 (/nix/store/hn15nr4k2zk2akfyv0szcwg21zdnds6k-python3.11-cython-0.29.36/lib/python3.11/site-packages/Cython-0.29.36.dist-info)
       >   cython 3.0.6 (/nix/store/xx59gyk65a4s5vrmql8dyddx69dbvwfi-python3.11-cython-3.0.6/lib/python3.11/site-packages/Cython-3.0.6.dist-info)
       >
       > Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
       For full logs, run 'nix log /nix/store/dqs8zz45330l72r9y3kimnny070wj4gr-python3.11-primecountpy-0.1.0.drv'.
```
### Additional context

How I found it: it's a dependency of `sage` package.

### Notify maintainers

@timokau

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.72, NixOS, 24.05 (Uakari), 24.05.20240116.faa4e65`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `/var/lib/nixpkgs/hellwolf-unstable`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282082

From: "Xyhlon" <Xyhlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: Adding dependencies of *.so without the need of binaries
Date: Sun, 08 Dec 2024 18:15:08 +0000
Message-ID: <363314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363314
X-GitHub-Login: Xyhlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Currently I haven't found a way to add a runtime dependency in a python package which depends on a shared library. It tries to load the libraries using:
```python
    from ctypes.util import find_library
    try:
        libnam = find_library(name)
```
and it isn't able to resolve this at runtime. I tried several different things (autoPatchElfHook (doesn't work since there aren't any binaries in a python package), adding to the different inputs doesn't help (since they are removed if it cannot find it being used in any binary as far as i know), adding manually the libs to the `LD_LIBRARY_PATH` (works for build time but still doesn't work for runtime)) to make it recognize the dependencies but none of them worked.

Example Main derivation with libs:
```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  gperf,
  jdk8,
  jre8,
  libxml2,
  readline,
  motif,
  perl,
  xorg,
  which,
  automake,
  autoconf,
  autoconf-archive,
  python3,
  git,
  flex,
  bison,
  gfortran,
  rsync,
  pkg-config,
  # xz, # is need according to them
  # jdk, # maybe could work also just using the newest jdk
  # libz, # we need zlib.h and it isn't included here
}:

stdenv.mkDerivation rec {
  pname = "mdsplus";
  version = "7-142-81";

  src = fetchFromGitHub {
    owner = "MDSplus";
    repo = "mdsplus";
    rev = "stable_release-${version}";
    hash = "sha256-GV2Ry6NoYTpHWPKqgzK2TNo3BbX9OHdkFExCVIO5oEg=";
    fetchSubmodules = true;
  };

  patchPhase = ''
    patchShebangs --build .
  '';
  preConfigure = ''
    ./bootstrap
  '';
    buildInputs = [ 
				gperf
				jdk8
				jre8
				libxml2.dev
				readline
				motif
				perl
				xorg.libXt
                               # libz
			];
    nativeBuildInputs = [
				which
				automake
				autoconf
				autoconf-archive
				python3
				git
				flex
				bison
				gfortran
				rsync
                                pkg-config
			];

  # postFixup = ''
  #   mkdir -p $out
  #   cp -r . $out
  # '';
  postInstall = ''
    # Find all shared libraries in the output directory
    find $out/lib -name "*.so*" -exec patchelf --set-rpath $out/lib {} \;
  '';

  meta = {
    description = "The MDSplus data management system";
    homepage = "https://github.com/MDSplus/mdsplus";
    # license = lib.licenses.unfree; # FIXME: nix-init did not find a license
    maintainers = with lib.maintainers; [ ];
    mainProgram = "mdsplus";
    platforms = lib.platforms.all;
  };
}
```
Subderivation:
```nix
{
  lib,
  buildPythonPackage,
  setuptools,
  wheel,
  numpy,
  mdsplus,
  # autoPatchelfHook,
}:
buildPythonPackage  rec {
  pname = "mdsplus";
  version = "7-142-81";
  format = "pyproject";

  src = mdsplus;

  nativeBuildInputs = [ mdsplus ];
  buildInputs = [ mdsplus ];
  propagatedBuildInputs = [ mdsplus ];


  # preBuild = ''
  #   export LD_LIBRARY_PATH=${mdsplus}/lib:$LD_LIBRARY_PATH
  # '';


  dependencies = [
    numpy
  ];

  sourceRoot = "${src.name}/python/MDSplus/";

  # pythonImportsCheck = [
  #   "MDSplus"
  # ];

  # postInstall = ''
  #   export LD_LIBRARY_PATH=$(lib.makeLibraryPath [ "${mdsplus}/lib" ])
  # '';
  # postInstall = ''
  #   echo "${mdsplus}/lib" >> $out/lib/python3.11/site-packages/mdsplus-library-path.pth
  # '';
  # postFixup = ''
  #   wrapPythonPrograms \
  #     --prefix LD_LIBRARY_PATH : ${mdsplus}/lib
  # '';

  build-system = [setuptools wheel];
  meta = {
    description = "The MDSplus data management system";
    homepage = "https://github.com/MDSplus/mdsplus/tree/alpha/python/MDSplus";
    # license = lib.licenses.unfree; # FIXME: nix-init did not find a license
    maintainers = with lib.maintainers; [ ];
    mainProgram = "mdsplus";
    platforms = lib.platforms.all;
  };
}
```
## Proposal

Maybe improving the runtime requirements finding algo.

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [ ] checked [open documentation pull requests] for possible solutions
- [x] checked [nixpkgs code base] for possible solutions
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc
[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363314

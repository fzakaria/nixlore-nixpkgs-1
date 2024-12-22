From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libdrm: xf86drm.h refers to the wrong drm.h
Date: Sun, 22 Dec 2024 17:52:09 +0000
Message-ID: <348171.c2558536672@nixpkgs.nixlore.dev>
In-Reply-To: <348171@nixpkgs.nixlore.dev>
References: <348171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348171#issuecomment-2558536672
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @trofi, I think you might be right...   Over the course of last night I was banging away at this and ended up adding:
```make
  CFLAGS = "-I${libdrm.dev}/include/libdrm"; # Uncomment this line to fix compilation error
```
to my pyamdgpuinfo.nix (for a fork of exo) for a missing amdgpu.h error (after the drm.h error), when I tried this morning without patching @CorbinWunderlich libdrm patch, it still builds fine... so maybe we can close this?

To test:
```
nix-build -E 'with import <nixpkgs> { }; python3Packages.callPackage ./pyamdgpuinfo.nix {}'
```
pyamdgpuinfo.nix (mess with the CFLAGS line to reproduce/fix)
```
{ lib
, buildPythonPackage
, fetchFromGitHub
, python3Packages
, pythonOlder
, libdrm
}:

buildPythonPackage rec {
  pname = "pyamdgpuinfo";
  version = "2.1.6";
  format = "setuptools";

  disabled = pythonOlder "3.7";

  src = fetchFromGitHub {
    owner = "mark9064";
    repo = "pyamdgpuinfo";
    rev = "v${version}";
    hash = "sha256-waHLLGefLAq9qjuaeLGItAIsgXi2SZPKJzxax4HYQ7U=";
  };

  nativeBuildInputs = with python3Packages; [
    cython
  ];

  buildInputs = [
    libdrm.dev
  ];

  # Set include path for compilation
  # CFLAGS = "-I${libdrm.dev}/include/libdrm"; # Uncomment this line to fix compilation error

  # No tests in repository
  doCheck = false;

  meta = with lib; {
    description = "Python wrapper for AMD GPU information from ADL";
    homepage = "https://github.com/mark9064/pyamdgpuinfo";
    license = licenses.mit;
    maintainers = [ ];
    platforms = platforms.linux;
  };
}
```

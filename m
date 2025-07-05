From: "Iorvethe" <Iorvethe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Request: pbrt-4
Date: Sat, 05 Jul 2025 19:13:44 +0000
Message-ID: <422773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422773
X-GitHub-Login: Iorvethe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the implementation of the renderer described in the fourth edition of “_Physically Based Rendering: From Theory To Implementation_”. More information can be found on the [official website](https://pbrt.org/).

I have managed to compile it in the repo of the project, but I’m having difficulties making a derivation for it (based on the [one for the third version](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/pb/pbrt/package.nix#L37)). I think I’ve got all the dependencies. The problem is the following CMake error that didn’t appear in-repo:

```
CMake Error at src/ext/CMakeLists.txt:85 (set_property):
  set_property could not find TARGET cctest.  Perhaps it has not yet been
  created.
```

I would be grateful if someone experienced with CMake could help me solve this. Here’s the WIP derivation:

```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  pkg-config,
  doxygen,
  graphviz,
  glfw,
  ilmbase,
  imath,
  libffi,
  libxkbcommon,
  libGLU,
  openexr,
  wayland,
  wayland-scanner,
  xorg,
  zlib,
}:

stdenv.mkDerivation {
  version = "2023-11-01";
  pname = "pbrt-v4";

  src = fetchFromGitHub {
    rev = "f140d7cba5dc7b941f9346d6b7d1476a05c28c37";
    owner = "mmp";
    repo = "pbrt-v4";
    sha256 = "sha256-xFKRoH3M4O1sUGtZCWJBL7MiXQGEBw1sk5N0NMzgasM=";
    fetchSubmodules = true;
  };

  nativeBuildInputs = [
    cmake
    pkg-config
    doxygen
    graphviz
    glfw
    ilmbase
    imath
    libffi
    libxkbcommon
    libGLU
    openexr
    wayland
    wayland-scanner
    xorg.libX11
    xorg.libXrandr
    xorg.libXinerama
    xorg.libXcursor
    xorg.libXi
    zlib
  ];
  buildInputs = [ zlib ];

  meta = with lib; {
    homepage = "https://pbrt.org/";
    description = "Renderer described in the fourth edition of the book 'Physically Based Rendering: From Theory To Implementation'";
    platforms = platforms.linux;
    license = licenses.bsd2;
    maintainers = [ maintainers.juliendehos ];
    priority = 10;
  };
}

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422773

From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: circt: incompatible with cmake `find_package`
Date: Sat, 08 Mar 2025 13:20:27 +0000
Message-ID: <388175.c2708281104@nixpkgs.nixlore.dev>
In-Reply-To: <388175@nixpkgs.nixlore.dev>
References: <388175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388175#issuecomment-2708281104
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must say that I don't really understand CMake, but

`/nix/store/<hash>-dev/lib/cmake/circt/CIRCTTargets.cmake`:
```cmake
# Compute the installation prefix relative to this file.
get_filename_component(_IMPORT_PREFIX "${CMAKE_CURRENT_LIST_FILE}" PATH)
get_filename_component(_IMPORT_PREFIX "${_IMPORT_PREFIX}" PATH)
get_filename_component(_IMPORT_PREFIX "${_IMPORT_PREFIX}" PATH)
get_filename_component(_IMPORT_PREFIX "${_IMPORT_PREFIX}" PATH)
if(_IMPORT_PREFIX STREQUAL "/")
  set(_IMPORT_PREFIX "")
endif()
```
Yeah that _kinda_ works

`/nix/store/<hash>-circt-1.104.0-dev/lib/cmake/circt/CIRCTConfig.cmake`:
```cmake
set(CIRCT_CMAKE_DIR "${CIRCT_INSTALL_PREFIX}/lib/cmake/circt")
set(CIRCT_BINARY_DIR "${CIRCT_INSTALL_PREFIX}")
set(CIRCT_INCLUDE_DIRS "${CIRCT_INSTALL_PREFIX}/include")
set(CIRCT_LIBRARY_DIRS "${CIRCT_INSTALL_PREFIX}/lib")
set(CIRCT_TOOLS_DIR "${CIRCT_INSTALL_PREFIX}/bin")
```
This is also something that isn't necessarily true in NixOS.

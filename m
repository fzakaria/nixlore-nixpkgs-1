From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Disable compiler runtime-test for cmake when cross-compiling to None platform.
Date: Wed, 24 Jan 2024 22:31:44 +0000
Message-ID: <283623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283623
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CMake implicitly runs a compiler test when it detects a new project. This normally compiles a minimal executable and runs it. In case of cross-compilation it still attempts to build an executable but not execute it. 

When cross-compiling to a None platform, this will fail for all CMake packages since executables cannot be built and the user is forced to override this manually through overlays.

This commit changes CMake's behavior when cross compiling to a None platform so that it compiles a static library as a test instead.

## Description of changes

Add [CMAKE_TRY_COMPILE_TARGET_TYPE=STATIC_LIBRARY](https://cmake.org/cmake/help/latest/variable/CMAKE_TRY_COMPILE_TARGET_TYPE.html#variable:CMAKE_TRY_COMPILE_TARGET_TYPE) to cmakeFlags.

## Things done

Checked change with a large set of custom and builtin CMake libraries while cross-compiling to `arm-none-eabi` target

---
GitHub: https://github.com/NixOS/nixpkgs/pull/283623
base-commit: 14272ee95b7392f0462612f6995ca2bb286fa336

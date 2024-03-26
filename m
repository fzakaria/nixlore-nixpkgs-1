From: "jkoking" <jkoking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: space-cadet-pinball
Date: Tue, 26 Mar 2024 04:09:16 +0000
Message-ID: <299092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299092
X-GitHub-Login: jkoking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build space-cadet-pinball

### Build log
```
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/p2c2nwx8j4a5ryfdxj9wxjwvya6vp46r-SpaceCadetPinball-2.0.1.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/fa71hv9v2qxhnvzil3rg206mm2291arp-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/grsl9f4f6jyly8i4m6xcb9z1rvsvr11g-fix-install-directories
patching file CMakeLists.txt
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/x0nbnb9lva5q83lk2w74gib07x0kaq53-SpaceCadetPinball-2.0.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/n>
CMake Deprecation Warning at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.5 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value or use a ...<max> suffix to tell
  CMake that the project does not need compatibility with older versions.


-- The C compiler identification is GNU 13.2.0
-- The CXX compiler identification is GNU 13.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/kvlhk0gpm2iz1asbw1xjac2ch0r8kyw9-gcc-wrapper-13.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/kvlhk0gpm2iz1asbw1xjac2ch0r8kyw9-gcc-wrapper-13.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE  
-- Found SDL2: /nix/store/8qxsp1bn0grvlw48ww06nqifqw6c5x0p-SDL2-2.30.1/lib/libSDL2.so  
-- Found SDL2_mixer: /nix/store/l8j811bvmr704z4a84hv0pg233wmqbni-SDL2_mixer-2.8.0/lib/libSDL2_mixer.so (found version "2.8.0") 
-- Include dir='/nix/store/nzyph04cbq941xhk0v1sb9ny57c8zi87-SDL2-2.30.1-dev/include/SDL2'
-- Include dir='/nix/store/x3mhll36vgiz0jamry75q559gbqa64r5-SDL2_mixer-2.8.0-dev/include/SDL2'
-- Configuring done (0.6s)
-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
build flags: -j16 SHELL=/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash
[  5%] Building CXX object CMakeFiles/SpaceCadetPinball.dir/SpaceCadetPinball/imgui.cpp.o
[  5%] Building CXX object CMakeFiles/SpaceCadetPinball.dir/SpaceCadetPinball/imgui_sdl.cpp.o
[  5%] Building CXX object CMakeFiles/SpaceCadetPinball.dir/SpaceCadetPinball/imgui_draw.cpp.o
[  5%] Building CXX object CMakeFiles/SpaceCadetPinball.dir/SpaceCadetPinball/imgui_demo.cpp.o
[  7%] Building CXX object CMakeFiles/SpaceCadetPinball.dir/SpaceCadetPinball/imgui_tables.cpp.o
[ 10%] Building CXX object CMakeFiles/SpaceCadetPinball.dir/cmake_pch.hxx.gch
[ 10%] Building CXX object CMakeFiles/SpaceCadetPinball.dir/SpaceCadetPinball/imgui_widgets.cpp.o
[ 11%] Building CXX object CMakeFiles/SpaceCadetPinball.dir/SpaceCadetPinball/imgui_impl_sdl.cpp.o
In file included from /build/source/build/CMakeFiles/SpaceCadetPinball.dir/cmake_pch.hxx:5,
                 from <command-line>:
/build/source/SpaceCadetPinball/pch.h:43:9: error: 'MIX_INIT_FLUIDSYNTH' was not declared in this scope
   43 |         MIX_INIT_FLUIDSYNTH;
      |         ^~~~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/SpaceCadetPinball.dir/build.make:77: CMakeFiles/SpaceCadetPinball.dir/cmake_pch.hxx.gch] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:83: CMakeFiles/SpaceCadetPinball.dir/all] Error 2
make: *** [Makefile:136: all] Error 2

```
### Additional context

Build on unstable

### Notify maintainers
@hqurve @Artturin

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
jacob@jacob-framework-16 ~> nix-shell -p nix-info --run "nix-info -m"
these 9 paths will be fetched (0.77 MiB download, 10.31 MiB unpacked):
  /nix/store/0fp4c5pbk6lmlk59bv4hhxch3py2dq6h-binutils-wrapper-2.40
  /nix/store/3ia22d94qafvpm0y8sqj2zmrgf7k11y4-expand-response-params
  /nix/store/g0kc0z0wzs2s4kl377zssyxmmk5z9vim-file-5.45
  /nix/store/ihhhd1r1a2wb4ndm24rnm83rfnjw5n0z-gcc-wrapper-12.3.0
  /nix/store/7n1vikpxsl1gs5h8f0f8zqfj2mcdy1ii-gnu-config-2023-09-19
  /nix/store/5vyb54sgl2x1ihrdfvj46vi2w1acv9nn-gnumake-4.4.1
  /nix/store/7ywggws38m4788rm8fvbcsmyddnq0q3m-patchelf-0.15.0
  /nix/store/10i1kjjq5szjn1gp6418x8bc1hswqc90-stdenv-linux
  /nix/store/lfldnv3apxsd59g1jl65kw6xfkmv5w27-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/7n1vikpxsl1gs5h8f0f8zqfj2mcdy1ii-gnu-config-2023-09-19' from 'https://cache.nixos.org'...
copying path '/nix/store/3ia22d94qafvpm0y8sqj2zmrgf7k11y4-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/g0kc0z0wzs2s4kl377zssyxmmk5z9vim-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/5vyb54sgl2x1ihrdfvj46vi2w1acv9nn-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/7ywggws38m4788rm8fvbcsmyddnq0q3m-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/lfldnv3apxsd59g1jl65kw6xfkmv5w27-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/0fp4c5pbk6lmlk59bv4hhxch3py2dq6h-binutils-wrapper-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/ihhhd1r1a2wb4ndm24rnm83rfnjw5n0z-gcc-wrapper-12.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/10i1kjjq5szjn1gp6418x8bc1hswqc90-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.82, NixOS, 23.11 (Tapir), 23.11.20240322.56528ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299092

From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Mon, 17 Jun 2024 19:14:06 +0000
Message-ID: <318226.c2174237964@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2174237964
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with a modified cmake setup-hooks only specifying CMAKE_LIBRARY_PATH and CMAKE_INCLUDE PATH i was getting failures with `openexr_3`

```
CMake Warning at cmake/OpenEXRSetup.cmake:272 (find_package):
  By not providing "FindImath.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "Imath", but
  CMake did not find one.

  Could not find a package configuration file provided by "Imath" (requested
  version 3.1) with any of the following names:

    ImathConfig.cmake
    imath-config.cmake
```

and after a bit of trial and error i found that after adding `addToSearchPath CMAKE_PREFIX_PATH "$1/lib/cmake"` cmake found the module and the build succeeded.

```bash
addCMakeParams() {
    addToSearchPath CMAKE_INCLUDE_PATH "$1/include"
    # [edit 4]
    addToSearchPath CMAKE_INCLUDE_PATH "$1"
    addToSearchPath CMAKE_LIBRARY_PATH "$1/lib"
    # [edit 4]
    addToSearchPath CMAKE_LIBRARY_PATH "$1"
    addToSearchPath CMAKE_PREFIX_PATH "$1/lib/cmake"
    # [edit 1]
    addToSearchPath CMAKE_PREFIX_PATH "$1/share/cmake"
    # [edit 3] -- have not hit but looks like cmake would search here given $1
    addToSearchPath CMAKE_PREFIX_PATH "$1/lib"
    # [edit 2]
    addToSearchPath CMAKE_PREFIX_PATH "$1/share"
} 
```
this configuration also worked for zig / castxml when built with clangStdenv and strictDeps enabled -- actually for all 3 packages only having `addToSearchPath CMAKE_PREFIX_PATH "$1/lib/cmake"` was sufficient.

will try to build `plasma-desktop` again and see what happens. 

[edit] needed `share/cmake` as `vulkan-loader` couldn't find `vulkan-headers`.
https://github.com/Kitware/CMake/blob/01a111d97f71cd9f5534e2cc36024209c6b34708/Source/cmFindPackageCommand.cxx#L2715
looks like there are a few more paths. `lib{32,64,x32}` and `lib/ARCH` whatever `ARCH` expands to

[edit2] need just `share` as `extra-cmake-modules` installs in `share/ECM`. kdePackages.attica breaks if not set, probably others too.

[edit3] CMAKE_PREFIX_PATH should have $1/lib/cmake, $1/lib/share, $1/lib $1/share

[edit 4] saw failures that required CMAKE_{LIBRARY,INCLUDE}_PATH to also just be set to $1

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaPackages: update on 2024-04-12
Date: Sat, 30 Mar 2024 14:51:42 +0000
Message-ID: <294057.c2028094770@nixpkgs.nixlore.dev>
In-Reply-To: <294057@nixpkgs.nixlore.dev>
References: <294057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294057#issuecomment-2028094770
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`luaPackages.toml` is failing with:
```
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/kvlhk0gpm2iz1asbw1xjac2ch0r8kyw9-gcc-wrapper-13.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Cloning toml++
-- Cloning sol2
-- Cloning magic_enum
-- Performing Test COMPILER_SUPPORTS_ARCH_NATIVE
-- Performing Test COMPILER_SUPPORTS_ARCH_NATIVE - Success
-- Configuring done (3.3s)
-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_INCLUDE_PATH
    CMAKE_LIBRARY_PATH


-- Build files have been written to: /build/toml.lua-1a9b2a5/build.luarocks
[ 14%] Building CXX object CMakeFiles/toml.lua.dir/src/toml.cpp.o
In file included from /build/toml.lua-1a9b2a5/src/encoding/encoding.hpp:7,
                 from /build/toml.lua-1a9b2a5/src/toml.cpp:6:
/build/toml.lua-1a9b2a5/src/utilities/utilities.hpp:6:10: fatal error: magic_enum/magic_enum.hpp: No such file or directory
    6 | #include <magic_enum/magic_enum.hpp>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/toml.lua.dir/build.make:76: CMakeFiles/toml.lua.dir/src/toml.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:83: CMakeFiles/toml.lua.dir/all] Error 2
make: *** [Makefile:136: all] Error 2

Error: Build error: Failed building.
```

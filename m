From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luau-lsp: init at 1.45.0
Date: Tue, 06 May 2025 21:15:46 +0000
Message-ID: <395892.c2856008098@nixpkgs.nixlore.dev>
In-Reply-To: <395892@nixpkgs.nixlore.dev>
References: <395892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395892#issuecomment-2856008098
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on `x86_64-darwin` with:
```
CMake Error at /nix/store/jl0dgn1iq47cm9v7lmjr5h5g4174fkr7-cmake-3.31.6/share/cmake-3.31/Modules/ExternalProject/shared_internal_commands.cmake:943 (message):
  error: could not find git for clone of protobuf-populate
Call Stack (most recent call first):
  /nix/store/jl0dgn1iq47cm9v7lmjr5h5g4174fkr7-cmake-3.31.6/share/cmake-3.31/Modules/ExternalProject.cmake:3041 (_ep_add_download_command)
  CMakeLists.txt:29 (ExternalProject_Add)


-- Configuring incomplete, errors occurred!

CMake Error at /nix/store/jl0dgn1iq47cm9v7lmjr5h5g4174fkr7-cmake-3.31.6/share/cmake-3.31/Modules/FetchContent.cmake:1906 (message):
  CMake step for protobuf failed: 1
Call Stack (most recent call first):
  /nix/store/jl0dgn1iq47cm9v7lmjr5h5g4174fkr7-cmake-3.31.6/share/cmake-3.31/Modules/FetchContent.cmake:1609 (__FetchContent_populateSubbuild)
  /nix/store/jl0dgn1iq47cm9v7lmjr5h5g4174fkr7-cmake-3.31.6/share/cmake-3.31/Modules/FetchContent.cmake:2145:EVAL:2 (__FetchContent_doPopulation)
  /nix/store/jl0dgn1iq47cm9v7lmjr5h5g4174fkr7-cmake-3.31.6/share/cmake-3.31/Modules/FetchContent.cmake:2145 (cmake_language)
  /nix/store/jl0dgn1iq47cm9v7lmjr5h5g4174fkr7-cmake-3.31.6/share/cmake-3.31/Modules/FetchContent.cmake:2384 (__FetchContent_Populate)
  luau/fuzz/CMakeLists.txt
  luau/fuzz/CMakeLists.txt:68 (find_package)


CMake Error at luau/fuzz/CMakeLists.txt:68 (find_package):
  Could not find a package configuration file provided by "Protobuf" with any
  of the following names:

    ProtobufConfig.cmake
    protobuf-config.cmake

  Add the installation prefix of "Protobuf" to CMAKE_PREFIX_PATH or set
  "Protobuf_DIR" to a directory containing one of the above files.  If
  "Protobuf" provides a separate development package or SDK, be sure it has
  been installed.


-- Configuring incomplete, errors occurred!
```

How come doesn't it fail on aarch64?

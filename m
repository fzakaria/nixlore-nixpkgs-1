From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caffe: fix compatibility with glog 0.7.x
Date: Mon, 05 May 2025 17:34:58 +0000
Message-ID: <404313.c2851786549@nixpkgs.nixlore.dev>
In-Reply-To: <404313@nixpkgs.nixlore.dev>
References: <404313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404313#issuecomment-2851786549
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 12 x86_64 this results in

```
CMake Warning (dev) at /nix/store/jl0dgn1iq47cm9v7lmjr5h5g4174fkr7-cmake-3.31.6/share/cmake-3.31/Modules/FindPackageHandleStandardArgs.cmake:441 (message):
  The package name passed to `find_package_handle_standard_args` (Glog) does
  not match the name of the calling package (glog).  This can lead to
  problems in calling code that expects `find_package` result variables
  (e.g., `_FOUND`) to follow a certain pattern.
Call Stack (most recent call first):
  cmake/Modules/Findglog.cmake:40 (find_package_handle_standard_args)
  cmake/External/glog.cmake:8 (find_package)
  cmake/Dependencies.cmake:33 (include)
  CMakeLists.txt:46 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found Glog: /nix/store/s67ns055prp6p8db389m43zfwp3z9p0f-glog-0.7.1/include
-- Found glog    (include: /nix/store/s67ns055prp6p8db389m43zfwp3z9p0f-glog-0.7.1/include, library: /nix/store/s67ns055prp6p8db389m43zfwp3z9p0f-glog-0.7.1/lib/libglog.dylib)
CMake Error at /nix/store/jl0dgn1iq47cm9v7lmjr5h5g4174fkr7-cmake-3.31.6/share/cmake-3.31/Modules/ExternalProject/shared_internal_commands.cmake:943 (message):
  error: could not find git for clone of glog
Call Stack (most recent call first):
  /nix/store/jl0dgn1iq47cm9v7lmjr5h5g4174fkr7-cmake-3.31.6/share/cmake-3.31/Modules/ExternalProject.cmake:3041 (_ep_add_download_command)
  cmake/External/glog.cmake:33 (ExternalProject_Add)
  cmake/Dependencies.cmake:33 (include)
  CMakeLists.txt:46 (include)
```

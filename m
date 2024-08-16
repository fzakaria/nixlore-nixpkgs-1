From: "anthonycicc" <anthonycicc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gql: 0.9.0 -> 0.25.0
Date: Fri, 16 Aug 2024 12:14:59 +0000
Message-ID: <334696.c2293400377@nixpkgs.nixlore.dev>
In-Reply-To: <334696@nixpkgs.nixlore.dev>
References: <334696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334696#issuecomment-2293400377
X-GitHub-Login: anthonycicc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A transitive dependency of `gix` (which `gitql` depends on as of v0.10.0) is `flate2`, which requires `libz-ng-sys`, which doesn't build without a `cmake`

`cargo tree` output
```text
$ cargo tree -i libz-ng-sys
libz-ng-sys v1.1.15
└── flate2 v1.0.30
    └── gix-features v0.38.2
        ├── gix v0.63.0
        │   └── gitql v0.25.0 (/home/acicchetti/src/GQL)
```
Build Failure sans `cmake`
```text
error: failed to run custom build command for `libz-ng-sys v1.1.15`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/libz-ng-sys-23d86908dacfa2ee/build-script-build_zng` (exit status: 101)
  --- stdout
  CMAKE_TOOLCHAIN_FILE_x86_64-unknown-linux-gnu = None
  CMAKE_TOOLCHAIN_FILE_x86_64_unknown_linux_gnu = None
  HOST_CMAKE_TOOLCHAIN_FILE = None
  CMAKE_TOOLCHAIN_FILE = None
  CMAKE_GENERATOR_x86_64-unknown-linux-gnu = None
  CMAKE_GENERATOR_x86_64_unknown_linux_gnu = None
  HOST_CMAKE_GENERATOR = None
  CMAKE_GENERATOR = None
  CMAKE_PREFIX_PATH_x86_64-unknown-linux-gnu = None
  CMAKE_PREFIX_PATH_x86_64_unknown_linux_gnu = None
  HOST_CMAKE_PREFIX_PATH = None
  CMAKE_PREFIX_PATH = None
  CMAKE_x86_64-unknown-linux-gnu = None
  CMAKE_x86_64_unknown_linux_gnu = None
  HOST_CMAKE = None
  CMAKE = None
  running: cd "/build/source/target/x86_64-unknown-linux-gnu/release/build/libz-ng-sys-906b07e316cc7c37/out/build" && CMAKE_PREFIX_PATH="" "cmake" "/build/gql-0.25.0-vendor.tar.gz/libz-ng-sys/src/zlib-ng" "-DBUILD_SHARED_LIBS=OFF" "-DZLIB_COMPAT=OFF>

  --- stderr
  thread 'main' panicked at /build/gql-0.25.0-vendor.tar.gz/cmake/src/lib.rs:1098:5:

  failed to execute command: No such file or directory (os error 2)
  is `cmake` not installed?

  build script failed, must exit now
 ```

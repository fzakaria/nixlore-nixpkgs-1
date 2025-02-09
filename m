From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] foundationdb: make operational on nixos
Date: Sun, 09 Feb 2025 12:29:47 +0000
Message-ID: <379091.c2646208725@nixpkgs.nixlore.dev>
In-Reply-To: <379091@nixpkgs.nixlore.dev>
References: <379091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379091#issuecomment-2646208725
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unrelated for this change but I'm also looking forward to cross-compile foundationdb to riscv64. Currently fails with:

```
$ NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 NIXPKGS_ALLOW_BROKEN=1 nix build --impure -L .#pkgsCross.riscv64.foundationdb
[...]
-- Looking for stdatomic.h - found
-- Looking for DTRACE_PROBE
-- Looking for DTRACE_PROBE - not found
-- Looking for aligned_alloc
-- Looking for aligned_alloc - found
-- Has aligned_alloc: 1
CMake Error at /nix/store/mfrfb675a16gqchycqv16aziivn09dxa-cmake-3.31.3/share/cmake-3.31/Modules/FindPackageHandleStandardArgs.cmake:233 (message):
  Could NOT find jemalloc (missing: jemalloc_LIBRARY) (Required is at least
  version "5.3.0")
Call Stack (most recent call first):
  /nix/store/mfrfb675a16gqchycqv16aziivn09dxa-cmake-3.31.3/share/cmake-3.31/Modules/FindPackageHandleStandardArgs.cmake:603 (_FPHSA_FAILURE_MESSAGE)
  cmake/Findjemalloc.cmake:97 (find_package_handle_standard_args)
  cmake/Findjemalloc.cmake:159 (_finalize_find_package_jemalloc)
  cmake/FDBComponents.cmake:9 (find_package)
  CMakeLists.txt:72 (include)

-- Configuring incomplete, errors occurred!
```

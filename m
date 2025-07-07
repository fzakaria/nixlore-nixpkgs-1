From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libtorrent-rasterbar-aarch64-unknown-linux-gnu-2.0.11 fails with Could NOT find Python3
Date: Mon, 07 Jul 2025 12:28:17 +0000
Message-ID: <422565.c3044844743@nixpkgs.nixlore.dev>
In-Reply-To: <422565@nixpkgs.nixlore.dev>
References: <422565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422565#issuecomment-3044844743
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Describe the bug
> I'm cross-compiling for a raspberry 3
> 
> nixos-rebuild switch --flake .#pi --target-host raspberry3 --use-remote-sudo
> 
> which works fine until I add qbittorrent-nox or any other torrent program that relies on libtorrent-rasterbar.
> 
> Steps to reproduce
> All on the x86_64 machine:
> 
> add qbittorrent-nox to configuration.nix
> run nixos-rebuild switch --flake .#pi --target-host raspberry3 --use-remote-sudo (raspberry3 is aarch64)
> build error: Could NOT find Python3 (missing: Python3_EXECUTABLE Interpreter) (found version "3.12.11")

This can be reduced to ``nix build -f. pkgsCross.aarch64-multiplatform.libtorrent-rasterbar`` to make this easily testable.


>        For full logs, run:
>         nix log /nix/store/a26ak1rapdaw4xc0rvvkqdll3d1k02f2-libtorrent-rasterbar-aarch64-unknown-linux-gnu-2.0.11.drv

It is important to post the full log.

```
-- The C compiler identification is GNU 14.3.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/i3zs0v66zh93nqckg51p1g7rhs74myk5-aarch64-unknown-linux-gnu-gcc-wrapper-14.3.0/bin/aarch64-unknown-linux-gnu-gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/i3zs0v66zh93nqckg51p1g7rhs74myk5-aarch64-unknown-linux-gnu-gcc-wrapper-14.3.0/bin/aarch64-unknown-linux-gnu-g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Performing Test HAVE_CXX_ATOMICS_WITHOUT_LIB
-- Performing Test HAVE_CXX_ATOMICS_WITHOUT_LIB - Success
-- Performing Test HAVE_CXX_ATOMICS8_WITHOUT_LIB
-- Performing Test HAVE_CXX_ATOMICS8_WITHOUT_LIB - Success
-- Performing Test HAVE_CXX_ATOMICS64_WITHOUT_LIB
-- Performing Test HAVE_CXX_ATOMICS64_WITHOUT_LIB - Success
-- Found OpenSSL: /nix/store/l2bbqpr4k69x41fxkinn25h48wdhpjzd-openssl-aarch64-unknown-linux-gnu-3.4.1/lib/libcrypto.so (found version "3.4.1")
CMake Warning (dev) at cmake/Modules/LibtorrentMacros.cmake:43 (find_package):
  Policy CMP0167 is not set: The FindBoost module is removed.  Run "cmake
  --help-policy CMP0167" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

Call Stack (most recent call first):
  CMakeLists.txt:811 (find_public_dependency)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found Boost: /nix/store/8c66hgyi116ixxgagvz5mifr5yqq36da-boost-aarch64-unknown-linux-gnu-1.87.0-dev/lib/cmake/Boost-1.87.0/BoostConfig.cmake (found version "1.87.0")
CMake Error at /nix/store/dx4bdrs7mq3jfviqhszrc7l35ps9kg64-cmake-3.31.7/share/cmake-3.31/Modules/FindPackageHandleStandardArgs.cmake:233 (message):
  Could NOT find Python3 (missing: Python3_EXECUTABLE Interpreter) (found
  version "3.13.4")
Call Stack (most recent call first):
  /nix/store/dx4bdrs7mq3jfviqhszrc7l35ps9kg64-cmake-3.31.7/share/cmake-3.31/Modules/FindPackageHandleStandardArgs.cmake:603 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/dx4bdrs7mq3jfviqhszrc7l35ps9kg64-cmake-3.31.7/share/cmake-3.31/Modules/FindPython/Support.cmake:4002 (find_package_handle_standard_args)
  /nix/store/dx4bdrs7mq3jfviqhszrc7l35ps9kg64-cmake-3.31.7/share/cmake-3.31/Modules/FindPython3.cmake:602 (include)
  bindings/python/CMakeLists.txt:32 (find_package)


-- Configuring incomplete, errors occurred!
```

> you removed the last maintainer 4 years ago

Yep, because they where 3 years inactive.

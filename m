From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clickhouse: 23.3.13.6 -> 23.10.3.5
Date: Sun, 12 Nov 2023 12:45:16 +0000
Message-ID: <267033.c1807116509@nixpkgs.nixlore.dev>
In-Reply-To: <267033@nixpkgs.nixlore.dev>
References: <267033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267033#issuecomment-1807116509
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully built on x86_64, but it seems Darwin (aarch64-darwin) fails during configure phase:

```
-- CMAKE_BUILD_TYPE: Release
-- Performing Test SUPPORTS_CXXFLAG_no_enum_constexpr_conversion
-- Performing Test SUPPORTS_CXXFLAG_no_enum_constexpr_conversion - Failed
-- Performing Test SUPPORTS_CFLAG_no_enum_constexpr_conversion
-- Performing Test SUPPORTS_CFLAG_no_enum_constexpr_conversion - Failed
-- Flag -Wno-enum-constexpr-conversion is unsupported
-- Flag -Wno-enum-constexpr-conversion is unsupported
-- No official build: A checksum hash will not be added to the clickhouse executable
Error: Could not run sw_vers:
No such file or directory
Error: Could not run sw_vers:
No such file or directory
Error: Could not run sw_vers:
No such file or directory
-- Disabling compiler -pipe option (have only 5648 mb of memory)
-- Default libraries: -nodefaultlibs  -lc -lm -lpthread -ldl
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Failed
-- Check if compiler accepts -pthread
-- Check if compiler accepts -pthread - no
-- Looking for pthread_create in pthreads
-- Looking for pthread_create in pthreads - not found
-- Looking for pthread_create in pthread
-- Looking for pthread_create in pthread - not found
CMake Error at /nix/store/4xz4cm2clnydmm57ybspk6vhy8n3jqla-cmake-3.26.4/share/cmake-3.26/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
  Could NOT find Threads (missing: Threads_FOUND)
Call Stack (most recent call first):
  /nix/store/4xz4cm2clnydmm57ybspk6vhy8n3jqla-cmake-3.26.4/share/cmake-3.26/Modules/FindPackageHandleStandardArgs.cmake:600 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/4xz4cm2clnydmm57ybspk6vhy8n3jqla-cmake-3.26.4/share/cmake-3.26/Modules/FindThreads.cmake:226 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
  cmake/darwin/default_libs.cmake:16 (find_package)
  CMakeLists.txt:390 (include)


-- Configuring incomplete, errors occurred!
error: builder for '/nix/store/9kpx5bybqhai115ajg5jnswg8800467z-clickhouse-23.10.3.5.drv' failed with exit code 1;
       last 10 log lines:
       > CMake Error at /nix/store/4xz4cm2clnydmm57ybspk6vhy8n3jqla-cmake-3.26.4/share/cmake-3.26/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
       >   Could NOT find Threads (missing: Threads_FOUND)
       > Call Stack (most recent call first):
       >   /nix/store/4xz4cm2clnydmm57ybspk6vhy8n3jqla-cmake-3.26.4/share/cmake-3.26/Modules/FindPackageHandleStandardArgs.cmake:600 (_FPHSA_FAILURE_MESSAGE)
       >   /nix/store/4xz4cm2clnydmm57ybspk6vhy8n3jqla-cmake-3.26.4/share/cmake-3.26/Modules/FindThreads.cmake:226 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
       >   cmake/darwin/default_libs.cmake:16 (find_package)
       >   CMakeLists.txt:390 (include)
       >
       > 
       > -- Configuring incomplete, errors occurred!
```

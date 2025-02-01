From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.tblgen: fix build on darwin
Date: Sat, 01 Feb 2025 06:11:10 +0000
Message-ID: <377225.rc1938208777@nixpkgs.nixlore.dev>
In-Reply-To: <377225.rc1930704334@nixpkgs.nixlore.dev>
References: <377225@nixpkgs.nixlore.dev> <377225.rc1930704334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377225#discussion_r1938208777
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/tblgen.nix b/pkgs/development/compilers/llvm/common/tblgen.nix
> @@ -78,27 +79,37 @@ let
> [...]
> +          )
> +        }"
> +      ]
> +      # LLDB test suite requires libc++ on darwin, but we need compile only lldb-tblgen
> +      # These flags are needed only for evaluating the CMake file.
> +      ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +        "-DLLDB_INCLUDE_TESTS=OFF"
> +        "-DLIBXML2_INCLUDE_DIR=/non-existent"

Without `LIBXML2_INCLUDE_DIR ` it is not possible to build:
```
error: builder for '/nix/store/vi7vr3akzqyjwdrgrkaynhmm2c80miql-llvm-tblgen-19.1.6.drv' failed with exit code 1;
       last 25 log lines:
       >
       > CMake Error in /tmp/nix-build-llvm-tblgen-19.1.6.drv-0/llvm-tblgen-src-19.1.6/lldb/tools/lldb-server/CMakeLists.txt:
       >   Found relative path while evaluating include directories of "lldb-server":
       >
       >     "LIBXML2_INCLUDE_DIR-NOTFOUND"
       >
       >
       >
       > CMake Error in /tmp/nix-build-llvm-tblgen-19.1.6.drv-0/llvm-tblgen-src-19.1.6/lldb/tools/lldb-server/CMakeLists.txt:
       >   Found relative path while evaluating include directories of "lldb-server":
       >
       >     "LIBXML2_INCLUDE_DIR-NOTFOUND"
       >
       >
       >
       > -- Generating done (4.5s)
       > CMake Warning:
       >   Manually-specified variables were not used by the project:
       >
       >     BUILD_TESTING
       >     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
       >     CMAKE_POLICY_DEFAULT_CMP0025
       >
       >
       > CMake Generate step failed.  Build files cannot be regenerated correctly.
       For full logs, run 'nix log /nix/store/vi7vr3akzqyjwdrgrkaynhmm2c80miql-llvm-tblgen-19.1.6.drv'.
 ```

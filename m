From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veridian: init at 0-unstable-2024-12-25
Date: Thu, 27 Feb 2025 10:51:58 +0000
Message-ID: <382957.c2687589268@nixpkgs.nixlore.dev>
In-Reply-To: <382957@nixpkgs.nixlore.dev>
References: <382957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382957#issuecomment-2687589268
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I get an error on not finding the ```requested version "7.0".``` without the patch.

```bash
error: builder for '/nix/store/1nvgppn02bsqg7gzsmyr2674cqmpzvld-veridian-0-unstable-2024-12-25.drv' failed with exit code 101;
       last 25 log lines:
       >   -- Detecting CXX compiler ABI info
       >   -- Detecting CXX compiler ABI info - done
       >   -- Check for working CXX compiler: /nix/store/888bkaqdpfpx72dd8bdc69qsqlgbhcvf-gcc-wrapper-13.3.0/bin/c++ - skipped
       >   -- Detecting CXX compile features
       >   -- Detecting CXX compile features - done
       >   -- Configuring incomplete, errors occurred!
       >
       >   --- stderr
       >   CMake Error at CMakeLists.txt:9 (find_package):
       >     Could not find a configuration file for package "slang" that is compatible
       >     with requested version "7.0".
       >
       >     The following configuration files were considered but not accepted:
       >
       >       /nix/store/22yi2v7ac6659g245fhlcnhgaw93vc1p-sv-lang-3.0/lib/cmake/slang/slangConfig.cmake, version: 3.0.0
       >
       >
       >
       >   thread 'main' panicked at /build/veridian-0-unstable-2024-12-25-vendor/cmake-0.1.50/src/lib.rs:1098:5:
       >
       >   command did not execute successfully, got: exit status: 1
       >
       >   build script failed, must exit now
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/1nvgppn02bsqg7gzsmyr2674cqmpzvld-veridian-0-unstable-2024-12-25.drv'.
error: 1 dependencies of derivation '/nix/store/744h0gijn351yqph0lrjkfd3372jdd1p-nix-shell-env.drv' failed to build
```


Should I take your changes and add the patches back in?

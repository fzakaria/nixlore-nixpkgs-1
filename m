From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages.rsbml: fix build
Date: Mon, 22 Apr 2024 21:23:50 +0000
Message-ID: <305638.c2070976859@nixpkgs.nixlore.dev>
In-Reply-To: <305638@nixpkgs.nixlore.dev>
References: <305638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305638#issuecomment-2070976859
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `libsbml`, i get this on `aarch64-darwin`:

```sh
-- The C compiler identification is Clang 16.0.6
-- The CXX compiler identification is Clang 16.0.6
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/v4p0piwwk3a9gwrhvxa8b04ljd1arviz-clang-wrapper-16.0.6/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/v4p0piwwk3a9gwrhvxa8b04ljd1arviz-clang-wrapper-16.0.6/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Check for working C compiler: /nix/store/v4p0piwwk3a9gwrhvxa8b04ljd1arviz-clang-wrapper-16.0.6/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Found SWIG: /nix/store/ada41dic6af4bkkpa1f7178jm7a418bh-swig-3.0.12/bin/swig (found version "3.0.12")
-- Found PkgConfig: /nix/store/3l8pzzkvvihqj5z1bymn5zcsm1a3gmp9-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Looking for sin in m
-- Looking for sin in m - found
-- Performing Test LIBXML_LIBXML_TEST
-- Performing Test LIBXML_LIBXML_TEST - Failed
-- LIBXML_LIBXML_TEST = 
-- Performing Test LIBXML_LIBXML_TEST2
-- Performing Test LIBXML_LIBXML_TEST2 - Failed
-- LIBXML_LIBXML_TEST2 = 
CMake Error at CMakeModules/FindLIBXML.cmake:142 (message):
  Unable to compile a test executable against LIBXML



      LIBXML_INCLUDE_DIR = /nix/store/1fzfrlh08afwsc5dr40bmr1cra1y6kx6-libxml2-2.12.6-dev/include/libxml2
      LIBXML_LIBRARY     = /nix/store/69p1zrdp1648ls30sn21v99v8bwapv5c-libxml2-2.12.6/lib/libxml2.so

  

      
Call Stack (most recent call first):
  CMakeLists.txt:446 (find_package)


-- Configuring incomplete, errors occurred!
error: builder for '/nix/store/wm00m4scqnlk8yvjs62z3jf9dg027g0b-libsbml-5.20.2.drv' failed with exit code 1;
       last 10 log lines:
       >       LIBXML_LIBRARY     = /nix/store/69p1zrdp1648ls30sn21v99v8bwapv5c-libxml2-2.12.6/lib/libxml2.so
       >
       >
       >
       >
       > Call Stack (most recent call first):
       >   CMakeLists.txt:446 (find_package)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/wm00m4scqnlk8yvjs62z3jf9dg027g0b-libsbml-5.20.2.drv'.
```

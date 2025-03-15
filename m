From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfds: init at 0.5.0
Date: Sat, 15 Mar 2025 11:10:10 +0000
Message-ID: <383140.c2726448309@nixpkgs.nixlore.dev>
In-Reply-To: <383140@nixpkgs.nixlore.dev>
References: <383140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383140#issuecomment-2726448309
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could run the test suite using this patch (put as `use-our-gtest.patch` next to the package.nix):

```diff
diff --git a/CMakeModules/unit_tests.cmake b/CMakeModules/unit_tests.cmake
index 6dcdd19..4b7d4d5 100644
--- a/CMakeModules/unit_tests.cmake
+++ b/CMakeModules/unit_tests.cmake
@@ -8,8 +8,7 @@ find_package(Threads REQUIRED)
 include(ExternalProject)
 ExternalProject_Add(
   googletest
-  GIT_REPOSITORY   https://github.com/google/googletest.git
-  GIT_TAG          "release-1.8.0"
+  DOWNLOAD_COMMAND true
   UPDATE_COMMAND   ""
   INSTALL_COMMAND  ""
   LOG_DOWNLOAD     ON
```

and:

```nix
{
  stdenv,
  lib,
  fetchFromGitHub,
  cmake,
  libxml2,
  lz4,
  zstd,
  nix-update-script,
}:

# test suite does not build with gtest 1.16
let
  gtest_1_8 = fetchFromGitHub {
    owner = "google";
    repo = "googletest";
    tag = "release-1.8.1";
    hash = "sha256-87sEny283oZbuaFfxNishy6uJylXYtwJfK8ea6Su4Ag=";
  };
in
stdenv.mkDerivation rec {
  pname = "libfds";
  version = "0.5.0";

  src = fetchFromGitHub {
    owner = "CESNET";
    repo = "libfds";
    tag = "v${version}";
    hash = "sha256-rYEUjMnKPxE0HxPZZ58DwrhPb89NpIjEnftqbsfkvTU=";
  };

  patches = [
    ./use-our-gtest.patch
  ];

  postPatch = lib.optionalString doCheck ''
    mkdir -p /build/source/build/tests/unit_tests/googletest-prefix/src
    cp -a ${gtest_1_8} /build/source/build/tests/unit_tests/googletest-prefix/src/googletest
    chmod -R u+w /build/source/build/tests/unit_tests/googletest-prefix/src/googletest
  '';

  buildInputs = [
    libxml2
    lz4
    zstd
  ];
  nativeBuildInputs = [ cmake ];

  cmakeFlags = [
    (lib.cmakeBool "ENABLE_TESTS" doCheck)
  ];

  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Components for parsing and processing IPFIX Messages";
    homepage = "https://github.com/CESNET/libfds";
    changelog = "https://github.com/CESNET/libfds/releases/tag/v${version}";
    license = lib.licenses.gpl2Plus;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ jaroslavpesek ];
  };
}
```

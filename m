From: "Yagiz Nizipli" <yagiz@cloudflare.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ada-url: init at 2.9.0
Date: Tue, 06 Aug 2024 00:48:17 +0000
Message-ID: <332611.patch.de8ae01b49d0@nixpkgs.nixlore.dev>
In-Reply-To: <332611@nixpkgs.nixlore.dev>
References: <332611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332611/commits/de8ae01b49d07f266ac2a6113b6259abaf4e2afb
X-GitHub-Login: anonrig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix              |  6 +++
 pkgs/by-name/ad/ada-url/conditional-dl.patch | 21 ++++++++
 pkgs/by-name/ad/ada-url/package.nix          | 55 ++++++++++++++++++++
 3 files changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/ad/ada-url/conditional-dl.patch
 create mode 100644 pkgs/by-name/ad/ada-url/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d034aa8c725c..acd291735302 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1430,6 +1430,12 @@
     githubId = 29845794;
     name = "Duncan Russell";
   };
+  anonrig = {
+    email = "yagiz@nizipli.com";
+    github = "anonrig";
+    githubId = 1935246;
+    name = "Yagiz Nizipli";
+  };
   anpin = {
     email = "pavel@anpin.fyi";
     github = "anpin";
diff --git a/pkgs/by-name/ad/ada-url/conditional-dl.patch b/pkgs/by-name/ad/ada-url/conditional-dl.patch
new file mode 100644
index 000000000000..7ca5d088b775
--- /dev/null
+++ b/pkgs/by-name/ad/ada-url/conditional-dl.patch
@@ -0,0 +1,21 @@
+diff --git a/cmake/CPM.cmake b/cmake/CPM.cmake
+index ad6b74a8..079eed46 100644
+--- a/cmake/CPM.cmake
++++ b/cmake/CPM.cmake
+@@ -16,9 +16,11 @@ endif()
+ # Expand relative path. This is important if the provided path contains a tilde (~)
+ get_filename_component(CPM_DOWNLOAD_LOCATION ${CPM_DOWNLOAD_LOCATION} ABSOLUTE)
+ 
+-file(DOWNLOAD
+-     https://github.com/cpm-cmake/CPM.cmake/releases/download/v${CPM_DOWNLOAD_VERSION}/CPM.cmake
+-     ${CPM_DOWNLOAD_LOCATION} EXPECTED_HASH SHA256=${CPM_HASH_SUM}
+-)
++if(NOT (EXISTS ${CPM_DOWNLOAD_LOCATION}))
++  file(DOWNLOAD
++       https://github.com/cpm-cmake/CPM.cmake/releases/download/v${CPM_DOWNLOAD_VERSION}/CPM.cmake
++       ${CPM_DOWNLOAD_LOCATION} EXPECTED_HASH SHA256=${CPM_HASH_SUM}
++  )
++endif()
+ 
+ include(${CPM_DOWNLOAD_LOCATION})
+ 
\ No newline at end of file
diff --git a/pkgs/by-name/ad/ada-url/package.nix b/pkgs/by-name/ad/ada-url/package.nix
new file mode 100644
index 000000000000..11c59676b9a0
--- /dev/null
+++ b/pkgs/by-name/ad/ada-url/package.nix
@@ -0,0 +1,55 @@
+{ lib, fetchFromGitHub, stdenv, cpm-cmake, simdjson, cmake, cxxopts, }:
+
+let
+  googletest = fetchFromGitHub {
+    owner = "google";
+    repo = "googletest";
+    rev = "v1.14.0";
+    hash = "sha256-t0RchAHTJbuI5YW4uyBPykTvcjy90JW9AOPNjIhwh6U=";
+  };
+  googlebenchmark = fetchFromGitHub {
+    owner = "google";
+    repo = "benchmark";
+    rev = "v1.6.0";
+    hash = "sha256-EAJk3JhLdkuGKRMtspTLejck8doWPd7Z0Lv/Mvf3KFY=";
+  };
+  pname = "ada-url";
+  version = "2.9.0";
+in stdenv.mkDerivation {
+  inherit pname version;
+  src = fetchFromGitHub {
+    owner = "ada-url";
+    repo = "ada";
+    rev = "v${version}";
+    hash = "sha256-eh/tOwU+sU/8FYYuRE7DL1v1Fp6bNFWneLtGG0wsWgA=";
+  };
+
+  patches = [ ./conditional-dl.patch ];
+
+  preConfigure = ''
+    mkdir -p ${placeholder "out"}/share/cpm
+    cp ${cpm-cmake}/share/cpm/CPM.cmake ${
+      placeholder "out"
+    }/share/cpm/CPM_0.38.6.cmake
+  '';
+
+  cmakeFlags = [
+    "-DCPM_SOURCE_CACHE=${placeholder "out"}/share"
+    "-DFETCHCONTENT_SOURCE_DIR_SIMDJSON=${simdjson.src}"
+    "-DFETCHCONTENT_SOURCE_DIR_GTEST=${googletest}"
+    "-DFETCHCONTENT_SOURCE_DIR_BENCHMARK=${googlebenchmark}"
+    "-DBUILD_SHARED_LIBS=ON"
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ cxxopts ];
+
+  meta = with lib; {
+    homepage = "https://www.ada-url.com/";
+    description = "WHATWG-compliant and fast URL parser written in modern C++";
+    license = with licenses; [ asl20 mit ];
+    platforms = platforms.all;
+    maintainers = with maintainers; [ anonrig ];
+  };
+}

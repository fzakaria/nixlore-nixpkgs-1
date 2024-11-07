From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/73] openjpeg: fix eval
Date: Thu, 07 Nov 2024 00:02:52 +0000
Message-ID: <354107.patch.0406f6c9a75f@nixpkgs.nixlore.dev>
In-Reply-To: <354107@nixpkgs.nixlore.dev>
References: <354107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354107/commits/0406f6c9a75fc1b14913111ad23be8879a7218c0
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.pylibjpeg-openjpeg tries to access openjpeg.src which
was changed to srcs in 1f9a1d01ba8ad00af4bff49c302f2071d35b1ac9. Change
it back.
---
 pkgs/by-name/op/openjpeg/package.nix | 40 +++++++++++++---------------
 1 file changed, 18 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/op/openjpeg/package.nix b/pkgs/by-name/op/openjpeg/package.nix
index 618a251ce515..15296d33b85d 100644
--- a/pkgs/by-name/op/openjpeg/package.nix
+++ b/pkgs/by-name/op/openjpeg/package.nix
@@ -17,29 +17,26 @@
 , vips
 }:
 
+let
+  # may need to get updated with package
+  # https://github.com/uclouvain/openjpeg-data
+  test-data = fetchFromGitHub {
+    owner = "uclouvain";
+    repo = "openjpeg-data";
+    rev = "a428429db695fccfc6d698bd13b6937dffd9d005";
+    hash = "sha256-udUi7sPNQJ5uCIAM8SqMGee6vRj1QbF9pLjdpNTQE5k=";
+  };
+in
 stdenv.mkDerivation rec {
   pname = "openjpeg";
   version = "2.5.2";
 
-  srcs = [
-    (fetchFromGitHub {
-      owner = "uclouvain";
-      repo = "openjpeg";
-      rev = "v${version}";
-      hash = "sha256-mQ9B3MJY2/bg0yY/7jUJrAXM6ozAHT5fmwES5Q1SGxw=";
-    })
-    # data for tests. may need to get updated with package
-    # https://github.com/uclouvain/openjpeg-data
-    (fetchFromGitHub {
-      name = "data";
-      owner = "uclouvain";
-      repo = "openjpeg-data";
-      rev = "a428429db695fccfc6d698bd13b6937dffd9d005";
-      hash = "sha256-udUi7sPNQJ5uCIAM8SqMGee6vRj1QbF9pLjdpNTQE5k=";
-    })
-  ];
-
-  sourceRoot = "source";
+  src = fetchFromGitHub {
+    owner = "uclouvain";
+    repo = "openjpeg";
+    rev = "v${version}";
+    hash = "sha256-mQ9B3MJY2/bg0yY/7jUJrAXM6ozAHT5fmwES5Q1SGxw=";
+  };
 
   outputs = [ "out" "dev" ];
 
@@ -51,9 +48,8 @@ stdenv.mkDerivation rec {
     (lib.cmakeBool "BUILD_JPIP_SERVER" jpipServerSupport)
     "-DBUILD_VIEWER=OFF"
     "-DBUILD_JAVA=OFF"
-    "-DOPJ_DATA_ROOT=../../data"
     (lib.cmakeBool "BUILD_TESTING" doCheck)
-  ];
+  ] ++ lib.optional doCheck "-DOPJ_DATA_ROOT=${test-data}";
 
   nativeBuildInputs = [ cmake pkg-config ];
 
@@ -61,7 +57,7 @@ stdenv.mkDerivation rec {
     ++ lib.optionals jpipServerSupport [ curl fcgi ]
     ++ lib.optional (jpipLibSupport) jdk;
 
-  # tests fail on aarch64-linux and powerpc64
+  # tests did fail on powerpc64
   doCheck = !stdenv.hostPlatform.isPower64
     && stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 

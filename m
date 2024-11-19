From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] fbthrift: move to `pkgs/by-name`
Date: Tue, 19 Nov 2024 15:14:32 +0000
Message-ID: <357299.patch.3aade2e4149a@nixpkgs.nixlore.dev>
In-Reply-To: <357299@nixpkgs.nixlore.dev>
References: <357299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357299/commits/3aade2e4149a087f5390c172d57d71a493809496
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dddd67fced92a76eeed32bc47c7116df1fcac968)
---
 pkgs/by-name/fb/fbthrift/package.nix          | 76 +++++++++++++++++++
 .../libraries/fbthrift/default.nix            | 76 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 76 insertions(+), 78 deletions(-)
 create mode 100644 pkgs/by-name/fb/fbthrift/package.nix
 delete mode 100644 pkgs/development/libraries/fbthrift/default.nix

diff --git a/pkgs/by-name/fb/fbthrift/package.nix b/pkgs/by-name/fb/fbthrift/package.nix
new file mode 100644
index 000000000000..818404c06b84
--- /dev/null
+++ b/pkgs/by-name/fb/fbthrift/package.nix
@@ -0,0 +1,76 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  bison,
+  libevent,
+  double-conversion,
+  fizz,
+  flex,
+  folly,
+  glog,
+  gflags,
+  libiberty,
+  mvfst,
+  openssl,
+  lib,
+  wangle,
+  zlib,
+  zstd,
+  apple-sdk_11,
+  darwinMinVersionHook,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fbthrift";
+  version = "2024.03.11.00";
+
+  src = fetchFromGitHub {
+    owner = "facebook";
+    repo = "fbthrift";
+    rev = "v${version}";
+    sha256 = "sha256-iCiiKNDlfKm1Y4SGzcSP6o/OdiRRrj9UEawW6qpBpSY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    bison
+    flex
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=${if stdenv.hostPlatform.isDarwin then "OFF" else "ON"}"
+  ];
+
+  buildInputs =
+    [
+      double-conversion
+      fizz
+      folly
+      glog
+      gflags
+      libevent
+      libiberty
+      mvfst
+      openssl
+      wangle
+      zlib
+      zstd
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      apple-sdk_11
+      (darwinMinVersionHook "11.0")
+    ];
+
+  meta = with lib; {
+    description = "Facebook's branch of Apache Thrift";
+    mainProgram = "thrift1";
+    homepage = "https://github.com/facebook/fbthrift";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [
+      pierreis
+      kylesferrazza
+    ];
+  };
+}
diff --git a/pkgs/development/libraries/fbthrift/default.nix b/pkgs/development/libraries/fbthrift/default.nix
deleted file mode 100644
index 818404c06b84..000000000000
--- a/pkgs/development/libraries/fbthrift/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  bison,
-  libevent,
-  double-conversion,
-  fizz,
-  flex,
-  folly,
-  glog,
-  gflags,
-  libiberty,
-  mvfst,
-  openssl,
-  lib,
-  wangle,
-  zlib,
-  zstd,
-  apple-sdk_11,
-  darwinMinVersionHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fbthrift";
-  version = "2024.03.11.00";
-
-  src = fetchFromGitHub {
-    owner = "facebook";
-    repo = "fbthrift";
-    rev = "v${version}";
-    sha256 = "sha256-iCiiKNDlfKm1Y4SGzcSP6o/OdiRRrj9UEawW6qpBpSY=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    bison
-    flex
-  ];
-
-  cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=${if stdenv.hostPlatform.isDarwin then "OFF" else "ON"}"
-  ];
-
-  buildInputs =
-    [
-      double-conversion
-      fizz
-      folly
-      glog
-      gflags
-      libevent
-      libiberty
-      mvfst
-      openssl
-      wangle
-      zlib
-      zstd
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      apple-sdk_11
-      (darwinMinVersionHook "11.0")
-    ];
-
-  meta = with lib; {
-    description = "Facebook's branch of Apache Thrift";
-    mainProgram = "thrift1";
-    homepage = "https://github.com/facebook/fbthrift";
-    license = licenses.asl20;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [
-      pierreis
-      kylesferrazza
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3f8f2b74de6c..3461e96da688 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9175,8 +9175,6 @@ with pkgs;
     autoreconfHook = buildPackages.autoreconfHook269;
   };
 
-  fbthrift = callPackage ../development/libraries/fbthrift { };
-
   fb303 = darwin.apple_sdk_11_0.callPackage ../development/libraries/fb303 { };
 
   inherit (callPackage ../development/libraries/ffmpeg { })

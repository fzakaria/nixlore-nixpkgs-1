From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] wangle: move to `pkgs/by-name`
Date: Tue, 19 Nov 2024 15:14:15 +0000
Message-ID: <357299.patch.1ec55048051e@nixpkgs.nixlore.dev>
In-Reply-To: <357299@nixpkgs.nixlore.dev>
References: <357299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357299/commits/1ec55048051eb7392a112b69b6d3cbe8e2594dd1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1b7c0a5eb09050f2ba618b00983e06255b813089)
---
 pkgs/by-name/wa/wangle/package.nix            | 93 +++++++++++++++++++
 pkgs/development/libraries/wangle/default.nix | 93 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 93 insertions(+), 94 deletions(-)
 create mode 100644 pkgs/by-name/wa/wangle/package.nix
 delete mode 100644 pkgs/development/libraries/wangle/default.nix

diff --git a/pkgs/by-name/wa/wangle/package.nix b/pkgs/by-name/wa/wangle/package.nix
new file mode 100644
index 000000000000..26271c5f0ac7
--- /dev/null
+++ b/pkgs/by-name/wa/wangle/package.nix
@@ -0,0 +1,93 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  libevent,
+  double-conversion,
+  glog,
+  gflags,
+  openssl,
+  fizz,
+  folly,
+  gtest,
+  apple-sdk_11,
+  darwinMinVersionHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wangle";
+  version = "2024.03.11.00";
+
+  src = fetchFromGitHub {
+    owner = "facebook";
+    repo = "wangle";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-fDtJ+9bZj+siKlMglYMkLO/+jldUmsS5V3Umk1gNdlo=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeDir = "../wangle";
+
+  cmakeFlags = [
+    "-Wno-dev"
+    (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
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
+      openssl
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      apple-sdk_11
+      (darwinMinVersionHook "11.0")
+    ];
+
+  doCheck = true;
+  checkInputs = [
+    gtest
+  ];
+  preCheck =
+    let
+      disabledTests =
+        [
+          # these depend on example pem files from the folly source tree (?)
+          "SSLContextManagerTest.TestSingleClientCAFileSet"
+          "SSLContextManagerTest.TestMultipleClientCAsSet"
+
+          # https://github.com/facebook/wangle/issues/206
+          "SSLContextManagerTest.TestSessionContextCertRemoval"
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isDarwin [
+          # flaky
+          "BroadcastPoolTest.ThreadLocalPool"
+          "Bootstrap.UDPClientServerTest"
+        ];
+    in
+    ''
+      export GTEST_FILTER="-${lib.concatStringsSep ":" disabledTests}"
+    '';
+
+  meta = with lib; {
+    description = "Open-source C++ networking library";
+    longDescription = ''
+      Wangle is a framework providing a set of common client/server
+      abstractions for building services in a consistent, modular, and
+      composable way.
+    '';
+    homepage = "https://github.com/facebook/wangle";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [
+      pierreis
+      kylesferrazza
+    ];
+  };
+})
diff --git a/pkgs/development/libraries/wangle/default.nix b/pkgs/development/libraries/wangle/default.nix
deleted file mode 100644
index 26271c5f0ac7..000000000000
--- a/pkgs/development/libraries/wangle/default.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  libevent,
-  double-conversion,
-  glog,
-  gflags,
-  openssl,
-  fizz,
-  folly,
-  gtest,
-  apple-sdk_11,
-  darwinMinVersionHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "wangle";
-  version = "2024.03.11.00";
-
-  src = fetchFromGitHub {
-    owner = "facebook";
-    repo = "wangle";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-fDtJ+9bZj+siKlMglYMkLO/+jldUmsS5V3Umk1gNdlo=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  cmakeDir = "../wangle";
-
-  cmakeFlags = [
-    "-Wno-dev"
-    (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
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
-      openssl
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      apple-sdk_11
-      (darwinMinVersionHook "11.0")
-    ];
-
-  doCheck = true;
-  checkInputs = [
-    gtest
-  ];
-  preCheck =
-    let
-      disabledTests =
-        [
-          # these depend on example pem files from the folly source tree (?)
-          "SSLContextManagerTest.TestSingleClientCAFileSet"
-          "SSLContextManagerTest.TestMultipleClientCAsSet"
-
-          # https://github.com/facebook/wangle/issues/206
-          "SSLContextManagerTest.TestSessionContextCertRemoval"
-        ]
-        ++ lib.optionals stdenv.hostPlatform.isDarwin [
-          # flaky
-          "BroadcastPoolTest.ThreadLocalPool"
-          "Bootstrap.UDPClientServerTest"
-        ];
-    in
-    ''
-      export GTEST_FILTER="-${lib.concatStringsSep ":" disabledTests}"
-    '';
-
-  meta = with lib; {
-    description = "Open-source C++ networking library";
-    longDescription = ''
-      Wangle is a framework providing a set of common client/server
-      abstractions for building services in a consistent, modular, and
-      composable way.
-    '';
-    homepage = "https://github.com/facebook/wangle";
-    license = licenses.asl20;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [
-      pierreis
-      kylesferrazza
-    ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 19081c2c60ab..578fedfe4fd2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11214,7 +11214,6 @@ with pkgs;
   vulkan-tools = callPackage ../tools/graphics/vulkan-tools {
     inherit (darwin.apple_sdk.frameworks) AppKit Cocoa;
   };
-  wangle = callPackage ../development/libraries/wangle { };
 
   wayland = darwin.apple_sdk_11_0.callPackage ../development/libraries/wayland { };
   wayland-scanner = callPackage ../development/libraries/wayland/scanner.nix { };

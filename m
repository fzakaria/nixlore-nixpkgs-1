From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] fizz: move to `pkgs/by-name`
Date: Tue, 19 Nov 2024 15:13:39 +0000
Message-ID: <357299.patch.05b4b1f26dc5@nixpkgs.nixlore.dev>
In-Reply-To: <357299@nixpkgs.nixlore.dev>
References: <357299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357299/commits/05b4b1f26dc547ad097ebb1dc312dc5873fc6790
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eb19c30c3ace43959738f0885b6c7f0f82a124a8)
---
 pkgs/by-name/fi/fizz/package.nix            | 92 +++++++++++++++++++++
 pkgs/development/libraries/fizz/default.nix | 92 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 92 insertions(+), 94 deletions(-)
 create mode 100644 pkgs/by-name/fi/fizz/package.nix
 delete mode 100644 pkgs/development/libraries/fizz/default.nix

diff --git a/pkgs/by-name/fi/fizz/package.nix b/pkgs/by-name/fi/fizz/package.nix
new file mode 100644
index 000000000000..542e09a0e878
--- /dev/null
+++ b/pkgs/by-name/fi/fizz/package.nix
@@ -0,0 +1,92 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libevent,
+  double-conversion,
+  glog,
+  lib,
+  zstd,
+  gflags,
+  libiberty,
+  openssl,
+  folly,
+  libsodium,
+  gtest,
+  zlib,
+  apple-sdk_11,
+  darwinMinVersionHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fizz";
+  version = "2024.03.11.00";
+
+  src = fetchFromGitHub {
+    owner = "facebookincubator";
+    repo = "fizz";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-IHWotiVUjGOvebXy4rwsh8U8UMxTrF1VaqXzZMjojiM=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeDir = "../fizz";
+
+  cmakeFlags = [
+    "-Wno-dev"
+    (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+  ];
+
+  NIX_LDFLAGS = "-lz";
+
+  buildInputs =
+    [
+      double-conversion
+      folly
+      glog
+      gflags
+      libevent
+      libiberty
+      libsodium
+      openssl
+      zlib
+      zstd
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
+      disabledTests = [
+        # these don't work with openssl 3.x probably due to
+        # https://github.com/openssl/openssl/issues/13283
+        "DefaultCertificateVerifierTest.TestVerifySuccess"
+        "DefaultCertificateVerifierTest.TestVerifyWithIntermediates"
+
+        # timing-related & flaky
+        "SlidingBloomReplayCacheTest.TestTimeBucketing"
+      ];
+    in
+    ''
+      export GTEST_FILTER="-${lib.concatStringsSep ":" disabledTests}"
+    '';
+
+  meta = with lib; {
+    description = "C++14 implementation of the TLS-1.3 standard";
+    homepage = "https://github.com/facebookincubator/fizz";
+    changelog = "https://github.com/facebookincubator/fizz/releases/tag/v${finalAttrs.version}";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [
+      pierreis
+      kylesferrazza
+    ];
+  };
+})
diff --git a/pkgs/development/libraries/fizz/default.nix b/pkgs/development/libraries/fizz/default.nix
deleted file mode 100644
index 542e09a0e878..000000000000
--- a/pkgs/development/libraries/fizz/default.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  libevent,
-  double-conversion,
-  glog,
-  lib,
-  zstd,
-  gflags,
-  libiberty,
-  openssl,
-  folly,
-  libsodium,
-  gtest,
-  zlib,
-  apple-sdk_11,
-  darwinMinVersionHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "fizz";
-  version = "2024.03.11.00";
-
-  src = fetchFromGitHub {
-    owner = "facebookincubator";
-    repo = "fizz";
-    rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-IHWotiVUjGOvebXy4rwsh8U8UMxTrF1VaqXzZMjojiM=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  cmakeDir = "../fizz";
-
-  cmakeFlags = [
-    "-Wno-dev"
-    (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
-  ];
-
-  NIX_LDFLAGS = "-lz";
-
-  buildInputs =
-    [
-      double-conversion
-      folly
-      glog
-      gflags
-      libevent
-      libiberty
-      libsodium
-      openssl
-      zlib
-      zstd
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
-      disabledTests = [
-        # these don't work with openssl 3.x probably due to
-        # https://github.com/openssl/openssl/issues/13283
-        "DefaultCertificateVerifierTest.TestVerifySuccess"
-        "DefaultCertificateVerifierTest.TestVerifyWithIntermediates"
-
-        # timing-related & flaky
-        "SlidingBloomReplayCacheTest.TestTimeBucketing"
-      ];
-    in
-    ''
-      export GTEST_FILTER="-${lib.concatStringsSep ":" disabledTests}"
-    '';
-
-  meta = with lib; {
-    description = "C++14 implementation of the TLS-1.3 standard";
-    homepage = "https://github.com/facebookincubator/fizz";
-    changelog = "https://github.com/facebookincubator/fizz/releases/tag/v${finalAttrs.version}";
-    license = licenses.bsd3;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [
-      pierreis
-      kylesferrazza
-    ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca326305c064..f99585bfe50a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9203,8 +9203,6 @@ with pkgs;
   };
   fftwMpi = fftw.override { enableMpi = true; };
 
-  fizz = callPackage ../development/libraries/fizz { };
-
   flint = callPackage ../development/libraries/flint { };
 
   flint3 = callPackage ../development/libraries/flint/3.nix { };

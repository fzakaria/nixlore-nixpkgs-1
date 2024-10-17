From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] glog: pkgs/by-name migration
Date: Thu, 17 Oct 2024 02:35:42 +0000
Message-ID: <349183.patch.0453ec278de3@nixpkgs.nixlore.dev>
In-Reply-To: <349183@nixpkgs.nixlore.dev>
References: <349183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349183/commits/0453ec278de3edd9d208b092c679d16d2f6b1b95
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glog/package.nix            | 108 ++++++++++++++++++++
 pkgs/development/libraries/glog/default.nix | 108 --------------------
 pkgs/top-level/all-packages.nix             |   2 -
 3 files changed, 108 insertions(+), 110 deletions(-)
 create mode 100644 pkgs/by-name/gl/glog/package.nix
 delete mode 100644 pkgs/development/libraries/glog/default.nix

diff --git a/pkgs/by-name/gl/glog/package.nix b/pkgs/by-name/gl/glog/package.nix
new file mode 100644
index 000000000000..a06d08916c98
--- /dev/null
+++ b/pkgs/by-name/gl/glog/package.nix
@@ -0,0 +1,108 @@
+{
+  cmake,
+  fetchFromGitHub,
+  gflags,
+  gtest,
+  lib,
+  perl,
+  stdenv,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "glog";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "glog";
+    rev = "v${version}";
+    hash = "sha256-+nwWP6VBmhgU7GCPSEGUzvUSCc48wXME181WpJ5ABP4=";
+  };
+
+  outputs = [
+    "dev"
+    "out"
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=ON"
+    # glog's custom FindUnwind.cmake module detects LLVM's unwind in case
+    # stdenv.cc is clang. But the module doesn't get installed, causing
+    # consumers of the CMake config file to fail at the configuration step.
+    # Explicitly disabling unwind support sidesteps the issue.
+    "-DWITH_UNWIND=OFF"
+    # Upstream disabled generation of pkg-config `.pc` files since
+    #     https://github.com/google/glog/releases/tag/v0.7.0
+    # because they are "undocumented and untested".
+    # Non-C++ dependents (that thus can't use CMake) may need them though
+    # to find `glog`, so we enable them.
+    "-DWITH_PKGCONFIG=ON"
+  ];
+
+  env.GTEST_FILTER =
+    let
+      filteredTests =
+        lib.optionals stdenv.hostPlatform.isMusl [
+          "Symbolize.SymbolizeStackConsumption"
+          "Symbolize.SymbolizeWithDemanglingStackConsumption"
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isStatic [
+          "LogBacktraceAt.DoesBacktraceAtRightLineWhenEnabled"
+        ]
+        ++ lib.optionals stdenv.cc.isClang [
+          # Clang optimizes an expected allocation away.
+          # See https://github.com/google/glog/issues/937
+          "DeathNoAllocNewHook.logging"
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isDarwin [
+          "LogBacktraceAt.DoesBacktraceAtRightLineWhenEnabled"
+        ];
+    in
+    "-${builtins.concatStringsSep ":" filteredTests}";
+
+  # Non-thread safe tests can fail
+  enableParallelChecking = false;
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ gtest ];
+
+  propagatedBuildInputs = [ gflags ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [ perl ];
+
+  checkPhase =
+    let
+      excludedTests =
+        lib.optionals stdenv.hostPlatform.isDarwin [
+          "mock-log"
+        ]
+        ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+          "logging" # works around segfaults on aarch64-darwin for now
+        ];
+      excludedTestsRegex = lib.optionalString (
+        excludedTests != [ ]
+      ) "(${lib.concatStringsSep "|" excludedTests})";
+    in
+    ''
+      runHook preCheck
+      ctest -E "${excludedTestsRegex}" --output-on-failure
+      runHook postCheck
+    '';
+
+  meta = {
+    description = "Library for application-level logging";
+    changelog = "https://github.com/google/glog/releases/tag/v${version}";
+    homepage = "https://github.com/google/glog";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      nh2
+      r-burns
+    ];
+  };
+}
diff --git a/pkgs/development/libraries/glog/default.nix b/pkgs/development/libraries/glog/default.nix
deleted file mode 100644
index a06d08916c98..000000000000
--- a/pkgs/development/libraries/glog/default.nix
+++ /dev/null
@@ -1,108 +0,0 @@
-{
-  cmake,
-  fetchFromGitHub,
-  gflags,
-  gtest,
-  lib,
-  perl,
-  stdenv,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "glog";
-  version = "0.7.1";
-
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "glog";
-    rev = "v${version}";
-    hash = "sha256-+nwWP6VBmhgU7GCPSEGUzvUSCc48wXME181WpJ5ABP4=";
-  };
-
-  outputs = [
-    "dev"
-    "out"
-  ];
-
-  cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=ON"
-    # glog's custom FindUnwind.cmake module detects LLVM's unwind in case
-    # stdenv.cc is clang. But the module doesn't get installed, causing
-    # consumers of the CMake config file to fail at the configuration step.
-    # Explicitly disabling unwind support sidesteps the issue.
-    "-DWITH_UNWIND=OFF"
-    # Upstream disabled generation of pkg-config `.pc` files since
-    #     https://github.com/google/glog/releases/tag/v0.7.0
-    # because they are "undocumented and untested".
-    # Non-C++ dependents (that thus can't use CMake) may need them though
-    # to find `glog`, so we enable them.
-    "-DWITH_PKGCONFIG=ON"
-  ];
-
-  env.GTEST_FILTER =
-    let
-      filteredTests =
-        lib.optionals stdenv.hostPlatform.isMusl [
-          "Symbolize.SymbolizeStackConsumption"
-          "Symbolize.SymbolizeWithDemanglingStackConsumption"
-        ]
-        ++ lib.optionals stdenv.hostPlatform.isStatic [
-          "LogBacktraceAt.DoesBacktraceAtRightLineWhenEnabled"
-        ]
-        ++ lib.optionals stdenv.cc.isClang [
-          # Clang optimizes an expected allocation away.
-          # See https://github.com/google/glog/issues/937
-          "DeathNoAllocNewHook.logging"
-        ]
-        ++ lib.optionals stdenv.hostPlatform.isDarwin [
-          "LogBacktraceAt.DoesBacktraceAtRightLineWhenEnabled"
-        ];
-    in
-    "-${builtins.concatStringsSep ":" filteredTests}";
-
-  # Non-thread safe tests can fail
-  enableParallelChecking = false;
-
-  strictDeps = true;
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [ gtest ];
-
-  propagatedBuildInputs = [ gflags ];
-
-  doCheck = true;
-
-  nativeCheckInputs = [ perl ];
-
-  checkPhase =
-    let
-      excludedTests =
-        lib.optionals stdenv.hostPlatform.isDarwin [
-          "mock-log"
-        ]
-        ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-          "logging" # works around segfaults on aarch64-darwin for now
-        ];
-      excludedTestsRegex = lib.optionalString (
-        excludedTests != [ ]
-      ) "(${lib.concatStringsSep "|" excludedTests})";
-    in
-    ''
-      runHook preCheck
-      ctest -E "${excludedTestsRegex}" --output-on-failure
-      runHook postCheck
-    '';
-
-  meta = {
-    description = "Library for application-level logging";
-    changelog = "https://github.com/google/glog/releases/tag/v${version}";
-    homepage = "https://github.com/google/glog";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      nh2
-      r-burns
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aaa98965e1dd..b734a46d362d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19839,8 +19839,6 @@ with pkgs;
 
   glm = callPackage ../development/libraries/glm { };
 
-  glog = callPackage ../development/libraries/glog { };
-
   gloox = callPackage ../development/libraries/gloox { };
 
   glpk = callPackage ../development/libraries/glpk { };

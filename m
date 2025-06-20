From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ng-log: init 0.8.2
Date: Fri, 20 Jun 2025 22:31:26 +0000
Message-ID: <418565.patch.8a19ce3d2e51@nixpkgs.nixlore.dev>
In-Reply-To: <418565@nixpkgs.nixlore.dev>
References: <418565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418565/commits/8a19ce3d2e5149f37f1339d8084415e555a9dd00
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/ng-log/ng-log/releases/tag/v0.8.2
---
 pkgs/by-name/ng/ng-log/package.nix | 100 +++++++++++++++++++++++++++++
 1 file changed, 100 insertions(+)
 create mode 100644 pkgs/by-name/ng/ng-log/package.nix

diff --git a/pkgs/by-name/ng/ng-log/package.nix b/pkgs/by-name/ng/ng-log/package.nix
new file mode 100644
index 000000000000..7abcf350d9ff
--- /dev/null
+++ b/pkgs/by-name/ng/ng-log/package.nix
@@ -0,0 +1,100 @@
+{
+  cmake,
+  fetchFromGitHub,
+  gflags,
+  gtest,
+  lib,
+  perl,
+  pkgsBuildHost,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ng-log";
+  version = "0.8.2";
+
+  src = fetchFromGitHub {
+    owner = "ng-log";
+    repo = "ng-log";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-NUMb65joJO+/NO/KlI7tQU2QnVMCxkJ5qqiaRuDjz6A=";
+  };
+
+  postPatch = lib.optionalString finalAttrs.finalPackage.doCheck ''
+    substituteInPlace src/logging_unittest.cc \
+      --replace-warn "/usr/bin/true" "${pkgsBuildHost.coreutils}/bin/true"
+  '';
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=ON"
+    # glog's custom FindUnwind.cmake module detects LLVM's unwind in case
+    # stdenv.cc is clang. But the module doesn't get installed, causing
+    # consumers of the CMake config file to fail at the configuration step.
+    # Explicitly disabling unwind support sidesteps the issue.
+    "-DWITH_UNWIND=OFF"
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
+  # There are some non-thread safe tests that can fail
+  enableParallelChecking = false;
+
+  nativeCheckInputs = [ perl ];
+
+  checkPhase =
+    let
+      excludedTests =
+        lib.optionals stdenv.hostPlatform.isDarwin [
+          "mock-log"
+        ]
+        ++ [
+          "logging" # works around segfaults for now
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
+    description = "C++14 library for application-level logging";
+    downloadPage = "https://github.com/ng-log/ng-log";
+    homepage = "https://ng-log.github.io/ng-log/";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ ];
+  };
+})

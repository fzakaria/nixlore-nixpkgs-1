From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grcov: move to by-name ;nixfmt
Date: Fri, 27 Sep 2024 08:22:41 +0000
Message-ID: <344835.patch.cf6ad7f59c50@nixpkgs.nixlore.dev>
In-Reply-To: <344835@nixpkgs.nixlore.dev>
References: <344835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344835/commits/cf6ad7f59c50c31f51784b8c4de6d704a5450960
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grcov/package.nix             | 44 +++++++++++++++++++
 pkgs/development/tools/misc/grcov/default.nix | 39 ----------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 44 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/gr/grcov/package.nix
 delete mode 100644 pkgs/development/tools/misc/grcov/default.nix

diff --git a/pkgs/by-name/gr/grcov/package.nix b/pkgs/by-name/gr/grcov/package.nix
new file mode 100644
index 000000000000..0c7be58e1238
--- /dev/null
+++ b/pkgs/by-name/gr/grcov/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "grcov";
+  version = "0.8.19";
+
+  src = fetchFromGitHub {
+    owner = "mozilla";
+    repo = "grcov";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-1t+hzB9sSApLScCkjBnLk9i2dsoEwZmWCFukEOvHhZI=";
+  };
+
+  cargoHash = "sha256-4KzFbfUqnGmle2fwSaHMPIJHQFDq8H2Qzm4FdYdqpuM=";
+
+  # tests do not find grcov path correctly
+  checkFlags =
+    let
+      skipList = [
+        "test_coveralls_service_job_id_is_not_sufficient"
+        "test_coveralls_service_name_is_not_sufficient"
+        "test_coveralls_works_with_just_service_name_and_job_id_args"
+        "test_coveralls_works_with_just_token_arg"
+        "test_integration"
+        "test_integration_guess_single_file"
+        "test_integration_zip_dir"
+        "test_integration_zip_zip"
+      ];
+      skipFlag = test: "--skip " + test;
+    in
+    builtins.concatStringsSep " " (builtins.map skipFlag skipList);
+
+  meta = {
+    description = "Rust tool to collect and aggregate code coverage data for multiple source files";
+    mainProgram = "grcov";
+    homepage = "https://github.com/mozilla/grcov";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ DieracDelta ];
+  };
+}
diff --git a/pkgs/development/tools/misc/grcov/default.nix b/pkgs/development/tools/misc/grcov/default.nix
deleted file mode 100644
index d097f389deb9..000000000000
--- a/pkgs/development/tools/misc/grcov/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib, rustPlatform, fetchFromGitHub }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "grcov";
-  version = "0.8.19";
-
-  src = fetchFromGitHub {
-    owner = "mozilla";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-1t+hzB9sSApLScCkjBnLk9i2dsoEwZmWCFukEOvHhZI=";
-  };
-
-  cargoHash = "sha256-4KzFbfUqnGmle2fwSaHMPIJHQFDq8H2Qzm4FdYdqpuM=";
-
-  # tests do not find grcov path correctly
-  checkFlags = let
-    skipList = [
-      "test_coveralls_service_job_id_is_not_sufficient"
-      "test_coveralls_service_name_is_not_sufficient"
-      "test_coveralls_works_with_just_service_name_and_job_id_args"
-      "test_coveralls_works_with_just_token_arg"
-      "test_integration"
-      "test_integration_guess_single_file"
-      "test_integration_zip_dir"
-      "test_integration_zip_zip"
-    ];
-    skipFlag = test: "--skip " + test;
-  in builtins.concatStringsSep " " (builtins.map skipFlag skipList);
-
-  meta = with lib; {
-    description =
-      "Rust tool to collect and aggregate code coverage data for multiple source files";
-    mainProgram = "grcov";
-    homepage = "https://github.com/mozilla/grcov";
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ DieracDelta ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 146daf3109aa..f32fee513141 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17890,8 +17890,6 @@ with pkgs;
   gradle_8 = wrapGradle gradle_8-unwrapped;
   gradle = wrapGradle gradle-unwrapped;
 
-  grcov = callPackage ../development/tools/misc/grcov { };
-
   gperf = callPackage ../development/tools/misc/gperf { };
   # 3.1 changed some parameters from int to size_t, leading to mismatches.
   gperf_3_0 = callPackage ../development/tools/misc/gperf/3.0.x.nix { };

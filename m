From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edgedb: 6.0.2 -> 6.1.0; migrate to pkgs/by-name
Date: Tue, 17 Dec 2024 10:59:03 +0000
Message-ID: <365876.patch.e54c1b70b63d@nixpkgs.nixlore.dev>
In-Reply-To: <365876@nixpkgs.nixlore.dev>
References: <365876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365876/commits/e54c1b70b63d3139c2204ea03c54e15037d55d1a
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/edgedb/edgedb-cli/compare/v6.0.2...v6.1.0

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 .../0001-dynamically-patchelf-binaries.patch  | 34 ++++++++
 pkgs/by-name/ed/edgedb/package.nix            | 84 +++++++++++++++++++
 .../0001-dynamically-patchelf-binaries.patch  | 34 --------
 pkgs/tools/networking/edgedb/default.nix      | 84 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 118 insertions(+), 120 deletions(-)
 create mode 100644 pkgs/by-name/ed/edgedb/0001-dynamically-patchelf-binaries.patch
 create mode 100644 pkgs/by-name/ed/edgedb/package.nix
 delete mode 100644 pkgs/tools/networking/edgedb/0001-dynamically-patchelf-binaries.patch
 delete mode 100644 pkgs/tools/networking/edgedb/default.nix

diff --git a/pkgs/by-name/ed/edgedb/0001-dynamically-patchelf-binaries.patch b/pkgs/by-name/ed/edgedb/0001-dynamically-patchelf-binaries.patch
new file mode 100644
index 000000000000..5b7b720fc7e7
--- /dev/null
+++ b/pkgs/by-name/ed/edgedb/0001-dynamically-patchelf-binaries.patch
@@ -0,0 +1,34 @@
+diff --git a/src/portable/install.rs b/src/portable/install.rs
+index 15944e4..f873349 100644
+--- a/src/portable/install.rs
++++ b/src/portable/install.rs
+@@ -134,8 +134,16 @@ fn unpack_package(cache_file: &Path, target_dir: &Path) -> anyhow::Result<()> {
+     for entry in arch.entries()? {
+         let mut entry = entry?;
+         let path = entry.path()?;
++        let is_inside_bin = {
++            let mut path_iter = path.iter();
++            path_iter.next(); // discards first folder
++            path_iter.as_path().starts_with("bin")
++        };
+         if let Some(path) = build_path(&target_dir, &path)? {
+-            entry.unpack(path)?;
++            entry.unpack(&path)?;
++            if is_inside_bin {
++                nix_patchelf_if_needed(&path);
++            }
+         }
+     }
+     bar.finish_and_clear();
+@@ -222,3 +230,11 @@ pub fn package(pkg_info: &PackageInfo) -> anyhow::Result<InstallInfo> {
+ 
+     Ok(info)
+ }
++
++fn nix_patchelf_if_needed(dest_path: &Path) {
++    let _ = ::std::process::Command::new("@patchelf@/bin/patchelf")
++        .arg("--set-interpreter")
++        .arg("@dynamicLinker@")
++        .arg(dest_path)
++        .output();
++}
diff --git a/pkgs/by-name/ed/edgedb/package.nix b/pkgs/by-name/ed/edgedb/package.nix
new file mode 100644
index 000000000000..8d07257fdbcd
--- /dev/null
+++ b/pkgs/by-name/ed/edgedb/package.nix
@@ -0,0 +1,84 @@
+{
+  stdenv,
+  lib,
+  patchelf,
+  fetchFromGitHub,
+  rustPlatform,
+  makeBinaryWrapper,
+  pkg-config,
+  curl,
+  openssl,
+  xz,
+  replaceVars,
+  # for passthru.tests:
+  edgedb,
+  testers,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "edgedb";
+  version = "6.1.0";
+
+  src = fetchFromGitHub {
+    owner = "edgedb";
+    repo = "edgedb-cli";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-iB0ZWciEx/Xiq+pMg3nMJNHumoy5Z8dB6ev7UneHnVg=";
+    fetchSubmodules = true;
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-oiDCUJamnl2ykvfs7V20dvr29ZAtSl+kZW4fzmlc1Ao=";
+  };
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    pkg-config
+  ];
+
+  buildInputs =
+    [
+      curl
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      openssl
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      xz
+    ];
+
+  checkFeatures = [ ];
+
+  patches = [
+    (replaceVars ./0001-dynamically-patchelf-binaries.patch {
+      inherit patchelf;
+      dynamicLinker = stdenv.cc.bintools.dynamicLinker;
+    })
+  ];
+
+  env = {
+    OPENSSL_NO_VENDOR = true;
+  };
+
+  doCheck = false;
+
+  passthru.tests.version = testers.testVersion {
+    package = edgedb;
+    command = "edgedb --version";
+  };
+
+  meta = {
+    description = "EdgeDB cli";
+    homepage = "https://www.edgedb.com/docs/cli/index";
+    license = with lib.licenses; [
+      asl20
+      # or
+      mit
+    ];
+    maintainers = with lib.maintainers; [
+      ahirner
+      kirillrdy
+    ];
+    mainProgram = "edgedb";
+  };
+}
diff --git a/pkgs/tools/networking/edgedb/0001-dynamically-patchelf-binaries.patch b/pkgs/tools/networking/edgedb/0001-dynamically-patchelf-binaries.patch
deleted file mode 100644
index 5b7b720fc7e7..000000000000
--- a/pkgs/tools/networking/edgedb/0001-dynamically-patchelf-binaries.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-diff --git a/src/portable/install.rs b/src/portable/install.rs
-index 15944e4..f873349 100644
---- a/src/portable/install.rs
-+++ b/src/portable/install.rs
-@@ -134,8 +134,16 @@ fn unpack_package(cache_file: &Path, target_dir: &Path) -> anyhow::Result<()> {
-     for entry in arch.entries()? {
-         let mut entry = entry?;
-         let path = entry.path()?;
-+        let is_inside_bin = {
-+            let mut path_iter = path.iter();
-+            path_iter.next(); // discards first folder
-+            path_iter.as_path().starts_with("bin")
-+        };
-         if let Some(path) = build_path(&target_dir, &path)? {
--            entry.unpack(path)?;
-+            entry.unpack(&path)?;
-+            if is_inside_bin {
-+                nix_patchelf_if_needed(&path);
-+            }
-         }
-     }
-     bar.finish_and_clear();
-@@ -222,3 +230,11 @@ pub fn package(pkg_info: &PackageInfo) -> anyhow::Result<InstallInfo> {
- 
-     Ok(info)
- }
-+
-+fn nix_patchelf_if_needed(dest_path: &Path) {
-+    let _ = ::std::process::Command::new("@patchelf@/bin/patchelf")
-+        .arg("--set-interpreter")
-+        .arg("@dynamicLinker@")
-+        .arg(dest_path)
-+        .output();
-+}
diff --git a/pkgs/tools/networking/edgedb/default.nix b/pkgs/tools/networking/edgedb/default.nix
deleted file mode 100644
index e52c3b6dfc88..000000000000
--- a/pkgs/tools/networking/edgedb/default.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  stdenv,
-  lib,
-  patchelf,
-  fetchFromGitHub,
-  rustPlatform,
-  makeBinaryWrapper,
-  pkg-config,
-  curl,
-  openssl,
-  xz,
-  replaceVars,
-  # for passthru.tests:
-  edgedb,
-  testers,
-}:
-rustPlatform.buildRustPackage rec {
-  pname = "edgedb";
-  version = "6.0.2";
-
-  src = fetchFromGitHub {
-    owner = "edgedb";
-    repo = "edgedb-cli";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-P55LwByDVO3pEzg4OZldXiyli8s5oHvV8MXCDwkF2+8=";
-    fetchSubmodules = true;
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
-    hash = "sha256-oRtgORzp0tabPcyArPgG8LGfYlSPhpaeRPT9QWF5BGs=";
-  };
-
-  nativeBuildInputs = [
-    makeBinaryWrapper
-    pkg-config
-  ];
-
-  buildInputs =
-    [
-      curl
-    ]
-    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-      openssl
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      xz
-    ];
-
-  checkFeatures = [ ];
-
-  patches = [
-    (replaceVars ./0001-dynamically-patchelf-binaries.patch {
-      inherit patchelf;
-      dynamicLinker = stdenv.cc.bintools.dynamicLinker;
-    })
-  ];
-
-  env = {
-    OPENSSL_NO_VENDOR = true;
-  };
-
-  doCheck = false;
-
-  passthru.tests.version = testers.testVersion {
-    package = edgedb;
-    command = "edgedb --version";
-  };
-
-  meta = {
-    description = "EdgeDB cli";
-    homepage = "https://www.edgedb.com/docs/cli/index";
-    license = with lib.licenses; [
-      asl20
-      # or
-      mit
-    ];
-    maintainers = with lib.maintainers; [
-      ahirner
-      kirillrdy
-    ];
-    mainProgram = "edgedb";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 42f40a1b32b0..f1b5cedf1e3b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -331,8 +331,6 @@ with pkgs;
     catch2 = catch2_3;
   };
 
-  edgedb = callPackage ../tools/networking/edgedb { };
-
   eludris = callPackage ../tools/misc/eludris { };
 
   enochecker-test = with python3Packages; callPackage ../development/tools/enochecker-test { };

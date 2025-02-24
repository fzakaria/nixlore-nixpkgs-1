From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edgedb: change name to gel, 6.1.2 -> 7.0.3
Date: Mon, 24 Feb 2025 08:12:29 +0000
Message-ID: <384703.patch.7a00bc50ca52@nixpkgs.nixlore.dev>
In-Reply-To: <384703@nixpkgs.nixlore.dev>
References: <384703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384703/commits/7a00bc50ca5236a8212401dbf6d1cbcbeecb9cd9
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/geldata/gel-cli/releases/tag/v7.0.0
https://github.com/geldata/gel-cli/releases/tag/v7.0.1
https://github.com/geldata/gel-cli/releases/tag/v7.0.2
https://github.com/geldata/gel-cli/releases/tag/v7.0.3

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 .../0001-dynamically-patchelf-binaries.patch  | 34 -------
 pkgs/by-name/ed/edgedb/package.nix            | 84 -----------------
 .../0001-dynamically-patchelf-binaries.patch  | 35 ++++++++
 pkgs/by-name/ge/gel/package.nix               | 89 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 5 files changed, 125 insertions(+), 118 deletions(-)
 delete mode 100644 pkgs/by-name/ed/edgedb/0001-dynamically-patchelf-binaries.patch
 delete mode 100644 pkgs/by-name/ed/edgedb/package.nix
 create mode 100644 pkgs/by-name/ge/gel/0001-dynamically-patchelf-binaries.patch
 create mode 100644 pkgs/by-name/ge/gel/package.nix

diff --git a/pkgs/by-name/ed/edgedb/0001-dynamically-patchelf-binaries.patch b/pkgs/by-name/ed/edgedb/0001-dynamically-patchelf-binaries.patch
deleted file mode 100644
index 5b7b720fc7e7..000000000000
--- a/pkgs/by-name/ed/edgedb/0001-dynamically-patchelf-binaries.patch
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
diff --git a/pkgs/by-name/ed/edgedb/package.nix b/pkgs/by-name/ed/edgedb/package.nix
deleted file mode 100644
index 9348ca320028..000000000000
--- a/pkgs/by-name/ed/edgedb/package.nix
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
-  version = "6.1.2";
-
-  src = fetchFromGitHub {
-    owner = "edgedb";
-    repo = "edgedb-cli";
-    tag = "v${version}";
-    hash = "sha256-7epi7cF6u3Y/Fomcd1+lQfIIRKzuqL6Qk3gTZGZnjv8=";
-    fetchSubmodules = true;
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
-    hash = "sha256-Iq960LU3Xxu5LHBENsZ48diPVJrdTHxtChtSp7yghCw=";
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
diff --git a/pkgs/by-name/ge/gel/0001-dynamically-patchelf-binaries.patch b/pkgs/by-name/ge/gel/0001-dynamically-patchelf-binaries.patch
new file mode 100644
index 000000000000..b232b589ac99
--- /dev/null
+++ b/pkgs/by-name/ge/gel/0001-dynamically-patchelf-binaries.patch
@@ -0,0 +1,35 @@
+diff --git a/src/portable/server/install.rs b/src/portable/server/install.rs
+index feb47f1..157d17a 100644
+--- a/src/portable/server/install.rs
++++ b/src/portable/server/install.rs
+@@ -229,8 +229,16 @@ fn unpack_package(cache_file: &Path, target_dir: &Path) -> anyhow::Result<()> {
+     for entry in arch.entries()? {
+         let mut entry = entry?;
+         let path = entry.path()?;
++        let is_inside_bin = {
++            let mut path_iter = path.iter();
++            path_iter.next(); // discards first path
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
+@@ -244,3 +252,12 @@ fn unlink_cache(cache_file: &Path) {
+         })
+         .ok();
+ }
++
++fn nix_patchelf_if_needed(dest_path: &Path) {
++    let _ = ::std::process::Command::new("@patchelf@/bin/patchelf")
++        .arg("--set-interpreter")
++        .arg("@dynamicLinker@")
++        .arg(dest_path)
++        .output();
++}
++
diff --git a/pkgs/by-name/ge/gel/package.nix b/pkgs/by-name/ge/gel/package.nix
new file mode 100644
index 000000000000..f82431586d1d
--- /dev/null
+++ b/pkgs/by-name/ge/gel/package.nix
@@ -0,0 +1,89 @@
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
+  gel,
+  testers,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "gel";
+  version = "7.0.3";
+
+  src = fetchFromGitHub {
+    owner = "geldata";
+    repo = "gel-cli";
+    tag = "v${version}";
+    hash = "sha256-QP4LtLgF2OWCsPCFzpLR8k/RetfEevSd8Uv/PciHCwk=";
+    fetchSubmodules = true;
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-s8UKYZs4GorM0qvAvE+HL+Qma2x05IDtuqYebMDrZHk=";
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
+  # cli warns when edgedb found but gel doesn't
+  postInstall = ''
+    mv $out/bin/edgedb $out/bin/gel
+  '';
+
+  doCheck = false;
+
+  passthru.tests.version = testers.testVersion {
+    package = gel;
+    command = "gel --version";
+  };
+
+  meta = {
+    description = "Gel cli";
+    homepage = "https://docs.geldata.com/reference/cli";
+    license = with lib.licenses; [
+      asl20
+      # or
+      mit
+    ];
+    maintainers = with lib.maintainers; [
+      ahirner
+      kirillrdy
+    ];
+    mainProgram = "gel";
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a902583045ee..edb2b0fcc4f5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -351,6 +351,7 @@ mapAliases {
   ec2-utils = amazon-ec2-utils; # Added 2022-02-01
 
   edUnstable = throw "edUnstable was removed; use ed instead"; # Added 2024-07-01
+  edgedb = throw "edgedb replaced to gel because of change of upstream"; # Added 2025-02-24
   elasticsearch7Plugins = elasticsearchPlugins;
   electronplayer = throw "'electronplayer' has been removed as it had been discontinued upstream since October 2024"; # Added 2024-12-17
 

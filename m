From: "nartsisss" <nartsiss+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cargo-hakari: move to pkgs/by-name
Date: Sun, 06 Oct 2024 20:36:45 +0000
Message-ID: <346942.patch.5a994fa2d84e@nixpkgs.nixlore.dev>
In-Reply-To: <346942@nixpkgs.nixlore.dev>
References: <346942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346942/commits/5a994fa2d84e536199c296a93048750da80dc74a
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-hakari/package.nix      | 48 +++++++++++++++++++
 .../tools/rust/cargo-hakari/default.nix       | 48 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 48 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/ca/cargo-hakari/package.nix
 delete mode 100644 pkgs/development/tools/rust/cargo-hakari/default.nix

diff --git a/pkgs/by-name/ca/cargo-hakari/package.nix b/pkgs/by-name/ca/cargo-hakari/package.nix
new file mode 100644
index 000000000000..cfdf5d6e65a3
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-hakari/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-hakari";
+  version = "0.9.33";
+
+  src = fetchFromGitHub {
+    owner = "guppy-rs";
+    repo = "guppy";
+    rev = "cargo-hakari-${version}";
+    sha256 = "sha256-oJZiGXsOl00Bim/olYYSqt/p3j6dTw25IURcwdXYrAo=";
+  };
+
+  cargoHash = "sha256-V9QmaZYBXj26HJrP8gABwhhUPwBxnyLoO4O45lnPyew=";
+
+  cargoBuildFlags = [
+    "-p"
+    "cargo-hakari"
+  ];
+  cargoTestFlags = [
+    "-p"
+    "cargo-hakari"
+  ];
+
+  meta = {
+    description = "Manage workspace-hack packages to speed up builds in large workspaces";
+    mainProgram = "cargo-hakari";
+    longDescription = ''
+      cargo hakari is a command-line application to manage workspace-hack crates.
+      Use it to speed up local cargo build and cargo check commands by 15-95%,
+      and cumulatively by 20-25% or more.
+    '';
+    homepage = "https://crates.io/crates/cargo-hakari";
+    changelog = "https://github.com/guppy-rs/guppy/blob/cargo-hakari-${version}/tools/cargo-hakari/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [
+      figsoda
+      macalinao
+    ];
+  };
+}
diff --git a/pkgs/development/tools/rust/cargo-hakari/default.nix b/pkgs/development/tools/rust/cargo-hakari/default.nix
deleted file mode 100644
index cfdf5d6e65a3..000000000000
--- a/pkgs/development/tools/rust/cargo-hakari/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "cargo-hakari";
-  version = "0.9.33";
-
-  src = fetchFromGitHub {
-    owner = "guppy-rs";
-    repo = "guppy";
-    rev = "cargo-hakari-${version}";
-    sha256 = "sha256-oJZiGXsOl00Bim/olYYSqt/p3j6dTw25IURcwdXYrAo=";
-  };
-
-  cargoHash = "sha256-V9QmaZYBXj26HJrP8gABwhhUPwBxnyLoO4O45lnPyew=";
-
-  cargoBuildFlags = [
-    "-p"
-    "cargo-hakari"
-  ];
-  cargoTestFlags = [
-    "-p"
-    "cargo-hakari"
-  ];
-
-  meta = {
-    description = "Manage workspace-hack packages to speed up builds in large workspaces";
-    mainProgram = "cargo-hakari";
-    longDescription = ''
-      cargo hakari is a command-line application to manage workspace-hack crates.
-      Use it to speed up local cargo build and cargo check commands by 15-95%,
-      and cumulatively by 20-25% or more.
-    '';
-    homepage = "https://crates.io/crates/cargo-hakari";
-    changelog = "https://github.com/guppy-rs/guppy/blob/cargo-hakari-${version}/tools/cargo-hakari/CHANGELOG.md";
-    license = with lib.licenses; [
-      mit
-      asl20
-    ];
-    maintainers = with lib.maintainers; [
-      figsoda
-      macalinao
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f8cd809caae6..1f22328e733a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15699,7 +15699,6 @@ with pkgs;
   cargo-diet = callPackage ../development/tools/rust/cargo-diet { };
   cargo-dist = callPackage ../development/tools/rust/cargo-dist { };
   cargo-espmonitor = callPackage ../development/tools/rust/cargo-espmonitor { };
-  cargo-hakari = callPackage ../development/tools/rust/cargo-hakari { };
   cargo-feature = callPackage ../development/tools/rust/cargo-feature { };
   cargo-fund = callPackage ../development/tools/rust/cargo-fund {
     inherit (darwin.apple_sdk.frameworks) Security;

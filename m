From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] cargo-tauri: migrate to by-name
Date: Mon, 19 Aug 2024 07:41:56 +0000
Message-ID: <335751.patch.e4efc386131d@nixpkgs.nixlore.dev>
In-Reply-To: <335751@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751/commits/e4efc386131d7b34cc99a6f0ce99d9b3fde8c195
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-tauri/package.nix       | 65 +++++++++++++++++++
 .../tools/rust/cargo-tauri/default.nix        | 65 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 65 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/ca/cargo-tauri/package.nix
 delete mode 100644 pkgs/development/tools/rust/cargo-tauri/default.nix

diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
new file mode 100644
index 000000000000..7ae69fa55283
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-tauri/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  openssl,
+  pkg-config,
+  glibc,
+  libsoup,
+  cairo,
+  gtk3,
+  webkitgtk,
+  darwin,
+}:
+
+let
+  inherit (darwin.apple_sdk.frameworks) CoreServices Security SystemConfiguration;
+in
+rustPlatform.buildRustPackage rec {
+  pname = "tauri";
+  version = "1.7.1-unstable-2024-08-16";
+
+  src = fetchFromGitHub {
+    owner = "tauri-apps";
+    repo = "tauri";
+    rev = "2b61447dfc167ec11724f99671bf9e2de0bf6768";
+    hash = "sha256-gKG7olZuTCkW+SKI3FVZqgS6Pp5hFemRJshdma8rpyg=";
+  };
+
+  # Manually specify the sourceRoot since this crate depends on other crates in the workspace. Relevant info at
+  # https://discourse.nixos.org/t/difficulty-using-buildrustpackage-with-a-src-containing-multiple-cargo-workspaces/10202
+  sourceRoot = "${src.name}/tooling/cli";
+
+  cargoHash = "sha256-VXg/dAhwPTSrLwJm8HNzAi/sVF9RqgpHIF3PZe1LjSA=";
+
+  buildInputs =
+    [ openssl ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      glibc
+      libsoup
+      cairo
+      gtk3
+      webkitgtk
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      CoreServices
+      Security
+      SystemConfiguration
+    ];
+  nativeBuildInputs = [ pkg-config ];
+
+  meta = {
+    description = "Build smaller, faster, and more secure desktop applications with a web frontend";
+    mainProgram = "cargo-tauri";
+    homepage = "https://tauri.app/";
+    license = with lib.licenses; [
+      asl20 # or
+      mit
+    ];
+    maintainers = with lib.maintainers; [
+      dit7ya
+      happysalada
+    ];
+  };
+}
diff --git a/pkgs/development/tools/rust/cargo-tauri/default.nix b/pkgs/development/tools/rust/cargo-tauri/default.nix
deleted file mode 100644
index 7ae69fa55283..000000000000
--- a/pkgs/development/tools/rust/cargo-tauri/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  fetchFromGitHub,
-  openssl,
-  pkg-config,
-  glibc,
-  libsoup,
-  cairo,
-  gtk3,
-  webkitgtk,
-  darwin,
-}:
-
-let
-  inherit (darwin.apple_sdk.frameworks) CoreServices Security SystemConfiguration;
-in
-rustPlatform.buildRustPackage rec {
-  pname = "tauri";
-  version = "1.7.1-unstable-2024-08-16";
-
-  src = fetchFromGitHub {
-    owner = "tauri-apps";
-    repo = "tauri";
-    rev = "2b61447dfc167ec11724f99671bf9e2de0bf6768";
-    hash = "sha256-gKG7olZuTCkW+SKI3FVZqgS6Pp5hFemRJshdma8rpyg=";
-  };
-
-  # Manually specify the sourceRoot since this crate depends on other crates in the workspace. Relevant info at
-  # https://discourse.nixos.org/t/difficulty-using-buildrustpackage-with-a-src-containing-multiple-cargo-workspaces/10202
-  sourceRoot = "${src.name}/tooling/cli";
-
-  cargoHash = "sha256-VXg/dAhwPTSrLwJm8HNzAi/sVF9RqgpHIF3PZe1LjSA=";
-
-  buildInputs =
-    [ openssl ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      glibc
-      libsoup
-      cairo
-      gtk3
-      webkitgtk
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      CoreServices
-      Security
-      SystemConfiguration
-    ];
-  nativeBuildInputs = [ pkg-config ];
-
-  meta = {
-    description = "Build smaller, faster, and more secure desktop applications with a web frontend";
-    mainProgram = "cargo-tauri";
-    homepage = "https://tauri.app/";
-    license = with lib.licenses; [
-      asl20 # or
-      mit
-    ];
-    maintainers = with lib.maintainers; [
-      dit7ya
-      happysalada
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f80f2ded90e5..f6dd8f09a047 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15799,7 +15799,6 @@ with pkgs;
   cargo-ui = callPackage ../development/tools/rust/cargo-ui { };
   cargo-unused-features = callPackage ../development/tools/rust/cargo-unused-features { };
 
-  cargo-tauri = callPackage ../development/tools/rust/cargo-tauri { };
   cargo-mobile2 = callPackage ../development/tools/rust/cargo-mobile2 { };
 
   cargo-valgrind = callPackage ../development/tools/rust/cargo-valgrind { };

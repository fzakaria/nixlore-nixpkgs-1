From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cargo2junit: nixfmt; move to by-name
Date: Tue, 24 Sep 2024 13:35:04 +0000
Message-ID: <344219.patch.73b4215dd70f@nixpkgs.nixlore.dev>
In-Reply-To: <344219@nixpkgs.nixlore.dev>
References: <344219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344219/commits/73b4215dd70f26c74145653d668a45e6d4008dc7
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo2junit/package.nix       | 25 +++++++++++++++++++
 .../tools/rust/cargo2junit/default.nix        | 21 ----------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 25 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/by-name/ca/cargo2junit/package.nix
 delete mode 100644 pkgs/development/tools/rust/cargo2junit/default.nix

diff --git a/pkgs/by-name/ca/cargo2junit/package.nix b/pkgs/by-name/ca/cargo2junit/package.nix
new file mode 100644
index 000000000000..c007a123fcca
--- /dev/null
+++ b/pkgs/by-name/ca/cargo2junit/package.nix
@@ -0,0 +1,25 @@
+{
+  fetchCrate,
+  lib,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo2junit";
+  version = "0.1.13";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-R3a87nXCnGhdeyR7409hFR5Cj3TFUWqaLNOtlXPsvto=";
+  };
+
+  cargoHash = "sha256-u5Pd967qxjqFl9fV/KkClLDBwKql7p66WqbIVBvWKuM=";
+
+  meta = with lib; {
+    description = "Converts cargo's json output (from stdin) to JUnit XML (to stdout)";
+    mainProgram = "cargo2junit";
+    homepage = "https://github.com/johnterickson/cargo2junit";
+    license = licenses.mit;
+    maintainers = with maintainers; [ alekseysidorov ];
+  };
+}
diff --git a/pkgs/development/tools/rust/cargo2junit/default.nix b/pkgs/development/tools/rust/cargo2junit/default.nix
deleted file mode 100644
index 907d92e3c437..000000000000
--- a/pkgs/development/tools/rust/cargo2junit/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ fetchCrate, lib, rustPlatform }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "cargo2junit";
-  version = "0.1.13";
-
-  src = fetchCrate {
-    inherit pname version;
-    hash = "sha256-R3a87nXCnGhdeyR7409hFR5Cj3TFUWqaLNOtlXPsvto=";
-  };
-
-  cargoHash = "sha256-u5Pd967qxjqFl9fV/KkClLDBwKql7p66WqbIVBvWKuM=";
-
-  meta = with lib; {
-    description = "Converts cargo's json output (from stdin) to JUnit XML (to stdout)";
-    mainProgram = "cargo2junit";
-    homepage = "https://github.com/johnterickson/cargo2junit";
-    license = licenses.mit;
-    maintainers = with maintainers; [ alekseysidorov ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bcc9af48f461..bf8f44ac831c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15694,8 +15694,6 @@ with pkgs;
   );
   buildRustCrateHelpers = callPackage ../build-support/rust/build-rust-crate/helpers.nix { };
 
-  cargo2junit = callPackage ../development/tools/rust/cargo2junit { };
-
   cargo-web = callPackage ../development/tools/rust/cargo-web {
     inherit (darwin.apple_sdk.frameworks) CoreServices Security;
   };

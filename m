From: "nartsisss" <nartsiss+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cargo-udeps: move to pkgs/by-name
Date: Fri, 10 Jan 2025 14:21:45 +0000
Message-ID: <372664.patch.211890bafa04@nixpkgs.nixlore.dev>
In-Reply-To: <372664@nixpkgs.nixlore.dev>
References: <372664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372664/commits/211890bafa041574b0f48f5ae756cf14759c0e0e
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-udeps/package.nix       | 44 +++++++++++++++++++
 .../tools/rust/cargo-udeps/default.nix        | 44 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 44 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/ca/cargo-udeps/package.nix
 delete mode 100644 pkgs/development/tools/rust/cargo-udeps/default.nix

diff --git a/pkgs/by-name/ca/cargo-udeps/package.nix b/pkgs/by-name/ca/cargo-udeps/package.nix
new file mode 100644
index 000000000000..42fdb08bca9a
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-udeps/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-udeps";
+  version = "0.1.54";
+
+  src = fetchFromGitHub {
+    owner = "est31";
+    repo = "cargo-udeps";
+    tag = "v${version}";
+    hash = "sha256-R4t1mzXX95rVbEuHvoAnxxEYt7XYg+Bmr8Mh4LIhnMs=";
+  };
+
+  cargoHash = "sha256-DigRCz9BicNI+bkEwdJEKy9i0pT9HAhLsN56hAbEzUI=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  # TODO figure out how to use provided curl instead of compiling curl from curl-sys
+  buildInputs = [ openssl ];
+
+  # Requires network access
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Find unused dependencies in Cargo.toml";
+    homepage = "https://github.com/est31/cargo-udeps";
+    changelog = "https://github.com/est31/cargo-udeps/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      b4dm4n
+      matthiasbeyer
+    ];
+    mainProgram = "cargo-udeps";
+  };
+}
diff --git a/pkgs/development/tools/rust/cargo-udeps/default.nix b/pkgs/development/tools/rust/cargo-udeps/default.nix
deleted file mode 100644
index 42fdb08bca9a..000000000000
--- a/pkgs/development/tools/rust/cargo-udeps/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  openssl,
-  nix-update-script,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "cargo-udeps";
-  version = "0.1.54";
-
-  src = fetchFromGitHub {
-    owner = "est31";
-    repo = "cargo-udeps";
-    tag = "v${version}";
-    hash = "sha256-R4t1mzXX95rVbEuHvoAnxxEYt7XYg+Bmr8Mh4LIhnMs=";
-  };
-
-  cargoHash = "sha256-DigRCz9BicNI+bkEwdJEKy9i0pT9HAhLsN56hAbEzUI=";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  # TODO figure out how to use provided curl instead of compiling curl from curl-sys
-  buildInputs = [ openssl ];
-
-  # Requires network access
-  doCheck = false;
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Find unused dependencies in Cargo.toml";
-    homepage = "https://github.com/est31/cargo-udeps";
-    changelog = "https://github.com/est31/cargo-udeps/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      b4dm4n
-      matthiasbeyer
-    ];
-    mainProgram = "cargo-udeps";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e2c5784e702c..84034642f290 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6776,8 +6776,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  cargo-udeps = callPackage ../development/tools/rust/cargo-udeps { };
-  
   cargo-vet = callPackage ../development/tools/rust/cargo-vet {
     inherit (darwin.apple_sdk.frameworks) Security;
   };

From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] cargo-audit: migrate to pkgs/by-name
Date: Thu, 28 Nov 2024 06:01:37 +0000
Message-ID: <359737.patch.592041ae85e5@nixpkgs.nixlore.dev>
In-Reply-To: <359737@nixpkgs.nixlore.dev>
References: <359737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359737/commits/592041ae85e573251ce8e0d3b338a38e6ac51e99
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-audit/package.nix       | 51 +++++++++++++++++++
 .../tools/rust/cargo-audit/default.nix        | 51 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 51 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/ca/cargo-audit/package.nix
 delete mode 100644 pkgs/development/tools/rust/cargo-audit/default.nix

diff --git a/pkgs/by-name/ca/cargo-audit/package.nix b/pkgs/by-name/ca/cargo-audit/package.nix
new file mode 100644
index 000000000000..278182395abf
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-audit/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  pkg-config,
+  openssl,
+  zlib,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-audit";
+  version = "0.21.2";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-bRBQpZ0YoKDh959a1a7+qEs2vh+dbP8vYcwbkNZQ5cQ=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-MIwKgQM3LoNV9vcs8FfxTzqXhIhLkYd91dMEgPH++zk=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    zlib
+  ];
+
+  buildFeatures = [ "fix" ];
+
+  # The tests require network access which is not available in sandboxed Nix builds.
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Audit Cargo.lock files for crates with security vulnerabilities";
+    mainProgram = "cargo-audit";
+    homepage = "https://rustsec.org";
+    changelog = "https://github.com/rustsec/rustsec/blob/cargo-audit/v${version}/cargo-audit/CHANGELOG.md";
+    license = with licenses; [
+      mit # or
+      asl20
+    ];
+    maintainers = with maintainers; [
+      basvandijk
+      figsoda
+      jk
+    ];
+  };
+}
diff --git a/pkgs/development/tools/rust/cargo-audit/default.nix b/pkgs/development/tools/rust/cargo-audit/default.nix
deleted file mode 100644
index 278182395abf..000000000000
--- a/pkgs/development/tools/rust/cargo-audit/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchCrate,
-  pkg-config,
-  openssl,
-  zlib,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "cargo-audit";
-  version = "0.21.2";
-
-  src = fetchCrate {
-    inherit pname version;
-    hash = "sha256-bRBQpZ0YoKDh959a1a7+qEs2vh+dbP8vYcwbkNZQ5cQ=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-MIwKgQM3LoNV9vcs8FfxTzqXhIhLkYd91dMEgPH++zk=";
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    openssl
-    zlib
-  ];
-
-  buildFeatures = [ "fix" ];
-
-  # The tests require network access which is not available in sandboxed Nix builds.
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Audit Cargo.lock files for crates with security vulnerabilities";
-    mainProgram = "cargo-audit";
-    homepage = "https://rustsec.org";
-    changelog = "https://github.com/rustsec/rustsec/blob/cargo-audit/v${version}/cargo-audit/CHANGELOG.md";
-    license = with licenses; [
-      mit # or
-      asl20
-    ];
-    maintainers = with maintainers; [
-      basvandijk
-      figsoda
-      jk
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f42d5aa4cfd0..931a64856386 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6562,7 +6562,6 @@ with pkgs;
 
   defaultCrateOverrides = callPackage ../build-support/rust/default-crate-overrides.nix { };
 
-  cargo-audit = callPackage ../development/tools/rust/cargo-audit { };
   cargo-c = callPackage ../development/tools/rust/cargo-c {
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
   };

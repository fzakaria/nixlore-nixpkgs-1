From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] amp: 0.7.0 -> 0.7.1
Date: Sat, 29 Mar 2025 01:53:10 +0000
Message-ID: <394165.patch.f5252bb1f186@nixpkgs.nixlore.dev>
In-Reply-To: <394165@nixpkgs.nixlore.dev>
References: <394165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394165/commits/f5252bb1f186073f8f6f909eb0d92748f53d9cdd
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix reversed or previously applied patch error.

Remove Darwin workaround

Fix nix formatting to RFC

Remove Darwin

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>

Remove stdenv
---
 pkgs/by-name/am/amp/package.nix             | 31 ++++--------
 pkgs/by-name/am/amp/update_time_crate.patch | 56 ---------------------
 2 files changed, 10 insertions(+), 77 deletions(-)
 delete mode 100644 pkgs/by-name/am/amp/update_time_crate.patch

diff --git a/pkgs/by-name/am/amp/package.nix b/pkgs/by-name/am/amp/package.nix
index 36f4a1ca6462..6381248a33bc 100644
--- a/pkgs/by-name/am/amp/package.nix
+++ b/pkgs/by-name/am/amp/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   rustPlatform,
   openssl,
@@ -9,46 +8,36 @@
   xorg,
   cmake,
   libgit2,
-  darwin,
   curl,
   writableTmpDirAsHomeHook,
+  git,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "amp";
-  version = "0.7.0";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "jmacdonald";
     repo = "amp";
     tag = version;
-    hash = "sha256-xNadwz2agPbxvgUqrUf1+KsWTmeNh8hJIWcNwTzzM/M=";
+    hash = "sha256-YK+HSWTtSVLK8n7NDiif3bBqp/dQW2UTYo3yYcZ5cIA=";
   };
 
-  cargoPatches = [ ./update_time_crate.patch ];
-
   useFetchCargoVendor = true;
-  cargoHash = "sha256-4lYywaPTfoOHEYHy+h7HfWn+OaDdk166tQ8ZFx9XZK0=";
+  cargoHash = "sha256-6enFOmIAYOgOdoeA+pk37+BobI5AGPBxjp73Gd4C+gI=";
 
   nativeBuildInputs = [
     cmake
     pkg-config
     python3
+    git
+  ];
+  buildInputs = [
+    openssl
+    xorg.libxcb
+    libgit2
   ];
-  buildInputs =
-    [
-      openssl
-      xorg.libxcb
-      libgit2
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin (
-      with darwin.apple_sdk.frameworks;
-      [
-        curl
-        Security
-        AppKit
-      ]
-    );
 
   nativeCheckInputs = [
     writableTmpDirAsHomeHook
diff --git a/pkgs/by-name/am/amp/update_time_crate.patch b/pkgs/by-name/am/amp/update_time_crate.patch
deleted file mode 100644
index 92f6ad73c9ea..000000000000
--- a/pkgs/by-name/am/amp/update_time_crate.patch
+++ /dev/null
@@ -1,56 +0,0 @@
-From 4ce866de7a2e1613951002ff61563a80e19a5c0c Mon Sep 17 00:00:00 2001
-From: Drewry Pope <drewrypope@gmail.com>
-Date: Wed, 28 Aug 2024 18:45:41 -0500
-Subject: [PATCH] update time
-
----
- Cargo.lock | 16 ++++++++++++----
- 1 file changed, 12 insertions(+), 4 deletions(-)
-
-diff --git a/Cargo.lock b/Cargo.lock
-index 0e1b8ff6..bd8b5814 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -864,6 +864,12 @@ dependencies = [
-  "minimal-lexical",
- ]
- 
-+[[package]]
-+name = "num-conv"
-+version = "0.1.0"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "51d515d32fb182ee37cda2ccdcb92950d6a3c2893aa280e540671c2cd0f3b1d9"
-+
- [[package]]
- name = "num-traits"
- version = "0.2.16"
-@@ -1372,12 +1378,13 @@ dependencies = [
- 
- [[package]]
- name = "time"
--version = "0.3.31"
-+version = "0.3.36"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "f657ba42c3f86e7680e53c8cd3af8abbe56b5491790b46e22e19c0d57463583e"
-+checksum = "5dfd88e563464686c916c7e46e623e520ddc6d79fa6641390f2e3fa86e83e885"
- dependencies = [
-  "deranged",
-  "itoa",
-+ "num-conv",
-  "powerfmt",
-  "serde",
-  "time-core",
-@@ -1392,10 +1399,11 @@ checksum = "ef927ca75afb808a4d64dd374f00a2adf8d0fcff8e7b184af886c3c87ec4a3f3"
- 
- [[package]]
- name = "time-macros"
--version = "0.2.16"
-+version = "0.2.18"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "26197e33420244aeb70c3e8c78376ca46571bc4e701e4791c2cd9f57dcb3a43f"
-+checksum = "3f252a68540fde3a3877aeea552b832b40ab9a69e318efd078774a01ddee1ccf"
- dependencies = [
-+ "num-conv",
-  "time-core",
- ]
- 

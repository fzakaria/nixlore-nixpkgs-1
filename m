From: "tengkuizdihar" <tengkuizdihar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treedome 0.4.5 -> 0.5.0
Date: Sun, 18 Aug 2024 11:48:28 +0000
Message-ID: <335588.patch.aea9abb55740@nixpkgs.nixlore.dev>
In-Reply-To: <335588@nixpkgs.nixlore.dev>
References: <335588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335588/commits/aea9abb5574047906774a72ab717ae1254f400cd
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/treedome/Cargo.lock  | 7 +++++--
 pkgs/by-name/tr/treedome/package.nix | 8 ++++----
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/tr/treedome/Cargo.lock b/pkgs/by-name/tr/treedome/Cargo.lock
index b4d9b1d5a7fc..cbcc60c02ff1 100644
--- a/pkgs/by-name/tr/treedome/Cargo.lock
+++ b/pkgs/by-name/tr/treedome/Cargo.lock
@@ -404,14 +404,16 @@ dependencies = [
 
 [[package]]
 name = "chrono"
-version = "0.4.35"
+version = "0.4.38"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "8eaf5903dcbc0a39312feb77df2ff4c76387d591b9fc7b04a238dcf8bb62639a"
+checksum = "a21f936df1771bf62b77f047b726c4625ff2e8aa607c01ec06e5a05bd8463401"
 dependencies = [
  "android-tzdata",
  "iana-time-zone",
+ "js-sys",
  "num-traits",
  "serde",
+ "wasm-bindgen",
  "windows-targets 0.52.4",
 ]
 
@@ -4230,6 +4232,7 @@ version = "0.0.0"
 dependencies = [
  "async-trait",
  "chacha20poly1305",
+ "chrono",
  "ciborium",
  "execute",
  "fix-path-env",
diff --git a/pkgs/by-name/tr/treedome/package.nix b/pkgs/by-name/tr/treedome/package.nix
index de0236d0a930..e9862594b808 100644
--- a/pkgs/by-name/tr/treedome/package.nix
+++ b/pkgs/by-name/tr/treedome/package.nix
@@ -22,12 +22,12 @@
 
 let
   pname = "treedome";
-  version = "0.4.5";
+  version = "0.5.0";
 
   src = fetchgit {
     url = "https://codeberg.org/solver-orgz/treedome";
     rev = version;
-    hash = "sha256-YkyjG/ee5WeO5OD4FZnWaqcOJO3YC0uQkbwGkCNBxC8=";
+    hash = "sha256-/spWAPJR8nLL8IIPErzdySzyRUXYlJtfWAJRVNXhqsc=";
     fetchLFS = true;
   };
 
@@ -37,7 +37,7 @@ let
 
     offlineCache = fetchYarnDeps {
       yarnLock = "${src}/yarn.lock";
-      hash = "sha256-CrD/n8z5fJKkBKEcvpRHJaqXBt1gbON7VsuLb2JGu1A=";
+      hash = "sha256-H9Y/heYEPU5LvIZAgVn0FhiNQ0QKAQEDQ1/oFogi9vc=";
     };
 
     nativeBuildInputs = [
@@ -131,7 +131,7 @@ rustPlatform.buildRustPackage {
   meta = with lib; {
     description = "Local-first, encrypted, note taking application organized in tree-like structures";
     homepage = " https://codeberg.org/solver-orgz/treedome";
-    license = licenses.agpl3Only;
+    license = licenses.agpl3Plus;
     platforms = [ "x86_64-linux" ];
     mainProgram = "treedome";
     maintainers = with maintainers; [ tengkuizdihar ];

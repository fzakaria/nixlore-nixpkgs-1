From: "zimward" <96021122+zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickwit: use vendored Cargo.lock instead of patching src
Date: Sat, 05 Oct 2024 00:34:07 +0000
Message-ID: <346553.patch.7c1dbbf7d913@nixpkgs.nixlore.dev>
In-Reply-To: <346553@nixpkgs.nixlore.dev>
References: <346553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346553/commits/7c1dbbf7d913dbd75b2fa3d6caa6bddabaeaea59
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/quickwit/default.nix      |  5 +---
 .../quickwit/update-time-for-rust-1.80.patch  | 28 -------------------
 2 files changed, 1 insertion(+), 32 deletions(-)
 delete mode 100644 pkgs/servers/search/quickwit/update-time-for-rust-1.80.patch

diff --git a/pkgs/servers/search/quickwit/default.nix b/pkgs/servers/search/quickwit/default.nix
index 56bada8cf1ba..8dbb25398bc1 100644
--- a/pkgs/servers/search/quickwit/default.nix
+++ b/pkgs/servers/search/quickwit/default.nix
@@ -71,6 +71,7 @@ rustPlatform.buildRustPackage rec {
       --replace-fail '.with_protos' '.with_includes(&["."]).with_protos'
     substituteInPlace ./quickwit-proto/build.rs \
       --replace-fail '.with_protos' '.with_includes(&["."]).with_protos'
+    cp /build/cargo-vendor-dir/Cargo.lock /build/source/quickwit/Cargo.lock
   '';
 
   sourceRoot = "${src.name}/quickwit";
@@ -96,10 +97,6 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
-  cargoPatches =[
-    ./update-time-for-rust-1.80.patch
-  ];
-
   CARGO_PROFILE_RELEASE_LTO = "fat";
   CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "1";
 
diff --git a/pkgs/servers/search/quickwit/update-time-for-rust-1.80.patch b/pkgs/servers/search/quickwit/update-time-for-rust-1.80.patch
deleted file mode 100644
index 225bf7f8a1c0..000000000000
--- a/pkgs/servers/search/quickwit/update-time-for-rust-1.80.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-diff --git a/Cargo.lock b/Cargo.lock
-index db5e22e6..6d48db37 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -8225,9 +8225,9 @@ dependencies = [
- 
- [[package]]
- name = "time"
--version = "0.3.34"
-+version = "0.3.36"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "c8248b6521bb14bc45b4067159b9b6ad792e2d6d754d6c41fb50e29fefe38749"
-+checksum = "5dfd88e563464686c916c7e46e623e520ddc6d79fa6641390f2e3fa86e83e885"
- dependencies = [
-  "deranged",
-  "itoa",
-@@ -8258,9 +8258,9 @@ dependencies = [
- 
- [[package]]
- name = "time-macros"
--version = "0.2.17"
-+version = "0.2.18"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "7ba3a3ef41e6672a2f0f001392bb5dcd3ff0a9992d618ca761a11c3121547774"
-+checksum = "3f252a68540fde3a3877aeea552b832b40ab9a69e318efd078774a01ddee1ccf"
- dependencies = [
-  "num-conv",
-  "time-core",

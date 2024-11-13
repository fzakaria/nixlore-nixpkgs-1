From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rustus: 0.7.6 -> 0.7.6-unstable-2024-05-10
Date: Wed, 13 Nov 2024 06:09:31 +0000
Message-ID: <355593.patch.e3b3940ed98f@nixpkgs.nixlore.dev>
In-Reply-To: <355593@nixpkgs.nixlore.dev>
References: <355593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355593/commits/e3b3940ed98f41c29786d8c65e1229f43969cf88
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustus/package.nix | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ru/rustus/package.nix b/pkgs/by-name/ru/rustus/package.nix
index 41a09a2d1e09..b1588cde67a7 100644
--- a/pkgs/by-name/ru/rustus/package.nix
+++ b/pkgs/by-name/ru/rustus/package.nix
@@ -11,7 +11,7 @@
 
 let
   pname = "rustus";
-  version = "0.7.6";
+  version = "0.7.6-unstable-2024-05-10";
 in
 rustPlatform.buildRustPackage {
   inherit pname version;
@@ -19,15 +19,11 @@ rustPlatform.buildRustPackage {
   src = fetchFromGitHub {
     owner = "s3rius";
     repo = pname;
-    rev = version;
-    hash = "sha256-osxdqwNUONCScFarpQV48C7CR1DVR/mCttaglqiAKPo=";
+    rev = "a7ebbc3f4c367b0c71b49972b1f6ebbeb08634b8";
+    hash = "sha256-S3hq6G78HRQVLJuuwfC6U7NQXMSdllrC/ZolVPZRTsA=";
   };
 
-  cargoPatch = [
-    ./0001-update-time-rs.diff
-  ];
-
-  cargoHash = "sha256-10mJ+9VznzHDmdKAsT3YamyG/P0JF8oPeVHaX44NWM4=";
+  cargoHash = "sha256-uN0nXI15LxtSQpUCOJ8QIdgw2OyQO3i5alTik/fI8GI=";
 
   env.OPENSSL_NO_VENDOR = 1;
 
@@ -67,12 +63,12 @@ rustPlatform.buildRustPackage {
   #   "--skip=util::tests::test_process_multi_addr"
   # ];
 
-  meta = with lib; {
+  meta = {
     description = "TUS protocol implementation in Rust";
     mainProgram = "rustus";
     homepage = "https://s3rius.github.io/rustus/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ happysalada ];
-    platforms = platforms.all;
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ happysalada ];
+    platforms = lib.platforms.all;
   };
 }

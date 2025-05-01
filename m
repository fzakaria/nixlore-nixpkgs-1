From: "Sam Willcocks" <sam@wlcx.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-embassy: fix build on darwin
Date: Thu, 01 May 2025 21:41:15 +0000
Message-ID: <403462.patch.790abc9b4e3b@nixpkgs.nixlore.dev>
In-Reply-To: <403462@nixpkgs.nixlore.dev>
References: <403462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403462/commits/790abc9b4e3bbfa251608564043955f1b6fc460f
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-embassy/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-embassy/package.nix b/pkgs/by-name/ca/cargo-embassy/package.nix
index 23999a0c6c36..2ca2d86be880 100644
--- a/pkgs/by-name/ca/cargo-embassy/package.nix
+++ b/pkgs/by-name/ca/cargo-embassy/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
@@ -18,7 +19,7 @@ rustPlatform.buildRustPackage {
     hash = "sha256-C8eFQFHYIj2P+zPOKLVBNX97UDVbbcdjbqh5n53ktCU=";
   };
 
-  buildInputs = [
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     udev
   ];
 
@@ -34,6 +35,7 @@ rustPlatform.buildRustPackage {
     homepage = "https://github.com/adinack/cargo-embassy";
     license = lib.licenses.gpl3Only;
     maintainers = [ lib.maintainers.samw ];
+    platforms = lib.platforms.unix;
     mainProgram = "cargo-embassy";
   };
 }

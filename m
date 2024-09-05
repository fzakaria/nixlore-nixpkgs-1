From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] deltachat-repl,deltachat-rpc-server: use OpenSSL from Nixpkgs
Date: Thu, 05 Sep 2024 14:00:26 +0000
Message-ID: <339805.patch.335bd898d6e6@nixpkgs.nixlore.dev>
In-Reply-To: <339805@nixpkgs.nixlore.dev>
References: <339805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339805/commits/335bd898d6e63f1572b4ed9ed3a1fbf0ad416a80
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deltachat-repl/package.nix       | 6 ++++--
 pkgs/by-name/de/deltachat-rpc-server/package.nix | 6 ++++--
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/de/deltachat-repl/package.nix b/pkgs/by-name/de/deltachat-repl/package.nix
index fe97f891caa7..eedda8a397af 100644
--- a/pkgs/by-name/de/deltachat-repl/package.nix
+++ b/pkgs/by-name/de/deltachat-repl/package.nix
@@ -1,6 +1,5 @@
 { rustPlatform
 , libdeltachat
-, perl
 , pkg-config
 }:
 
@@ -10,10 +9,13 @@ rustPlatform.buildRustPackage {
   inherit (libdeltachat) version src cargoLock buildInputs;
 
   nativeBuildInputs = [
-    perl
     pkg-config
   ];
 
+  env = {
+    OPENSSL_NO_VENDOR = true;
+  };
+
   cargoBuildFlags = [ "--package" "deltachat-repl" ];
 
   doCheck = false;
diff --git a/pkgs/by-name/de/deltachat-rpc-server/package.nix b/pkgs/by-name/de/deltachat-rpc-server/package.nix
index b7d0dbef2374..1e1e95796771 100644
--- a/pkgs/by-name/de/deltachat-rpc-server/package.nix
+++ b/pkgs/by-name/de/deltachat-rpc-server/package.nix
@@ -1,6 +1,5 @@
 { rustPlatform
 , libdeltachat
-, perl
 , pkg-config
 }:
 
@@ -10,10 +9,13 @@ rustPlatform.buildRustPackage {
   inherit (libdeltachat) version src cargoLock buildInputs;
 
   nativeBuildInputs = [
-    perl
     pkg-config
   ];
 
+  env = {
+    OPENSSL_NO_VENDOR = true;
+  };
+
   cargoBuildFlags = [ "--package" "deltachat-rpc-server" ];
 
   doCheck = false;

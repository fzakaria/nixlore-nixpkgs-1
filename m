From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eflite: add bot-wxt1221 as maintainers; fix build
Date: Sat, 28 Sep 2024 02:34:32 +0000
Message-ID: <344991.patch.1b2f7022bd32@nixpkgs.nixlore.dev>
In-Reply-To: <344991@nixpkgs.nixlore.dev>
References: <344991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344991/commits/1b2f7022bd324354af2da81b9fa054c46936a797
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ef/eflite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ef/eflite/package.nix b/pkgs/by-name/ef/eflite/package.nix
index 7624c2729fcf..a6aa478947e8 100644
--- a/pkgs/by-name/ef/eflite/package.nix
+++ b/pkgs/by-name/ef/eflite/package.nix
@@ -8,7 +8,7 @@
   debug ? false,
 }:
 
-stdenv.mkDerivation (finalAttrs:{
+stdenv.mkDerivation (finalAttrs: {
   pname = "eflite";
   version = "0.4.1";
 
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs:{
   ];
 
   configureFlags = [
-    "flite_dir=${flite}"
+    "flite_dir=${flite.dev}"
     "--with-audio=alsa"
     "--with-vox=cmu_us_kal16"
   ];
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs:{
     '';
     license = lib.licenses.gpl2;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
     mainProgram = "eflite";
   };
 })

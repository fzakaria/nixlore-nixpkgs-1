From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bant: add passthru.updateScript
Date: Mon, 04 Nov 2024 13:49:25 +0000
Message-ID: <353646.patch.99ad7e764915@nixpkgs.nixlore.dev>
In-Reply-To: <353646@nixpkgs.nixlore.dev>
References: <353646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353646/commits/99ad7e764915be4b8261c75014c0409e5b916245
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bant/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ba/bant/package.nix b/pkgs/by-name/ba/bant/package.nix
index c0f181dd41db..c92f5e55a89f 100644
--- a/pkgs/by-name/ba/bant/package.nix
+++ b/pkgs/by-name/ba/bant/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   bazel_6,
   jdk,
+  nix-update-script,
 }:
 
 let
@@ -60,14 +61,16 @@ buildBazelPackage rec {
     '';
   };
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     description = "Bazel/Build Analysis and Navigation Tool";
     homepage = "http://bant.build/";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [
       hzeller
       lromor
     ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
 }

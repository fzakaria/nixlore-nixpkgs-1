From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rapidjson: remove uses of `with`
Date: Sat, 02 Nov 2024 14:23:03 +0000
Message-ID: <353136.patch.18ea4d347856@nixpkgs.nixlore.dev>
In-Reply-To: <353136@nixpkgs.nixlore.dev>
References: <353136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353136/commits/18ea4d347856280975d37fc035c31a4f1cc93f24
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rapidjson/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ra/rapidjson/package.nix b/pkgs/by-name/ra/rapidjson/package.nix
index 5263df6abbf2..09707dc75b9a 100644
--- a/pkgs/by-name/ra/rapidjson/package.nix
+++ b/pkgs/by-name/ra/rapidjson/package.nix
@@ -70,15 +70,15 @@ stdenv.mkDerivation (finalAttrs: {
     valgrind
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Fast JSON parser/generator for C++ with both SAX/DOM style API";
     homepage = "http://rapidjson.org/";
-    license = licenses.mit;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [
-      dotlambda
-      Madouura
-      tobim
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = [
+      lib.maintainers.dotlambda
+      lib.maintainers.Madouura
+      lib.maintainers.tobim
     ];
   };
 })

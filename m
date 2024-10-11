From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] welle-io: remove nested "with lib" in meta.
Date: Fri, 11 Oct 2024 21:49:32 +0000
Message-ID: <347999.patch.aa15d45adf57@nixpkgs.nixlore.dev>
In-Reply-To: <347999@nixpkgs.nixlore.dev>
References: <347999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347999/commits/aa15d45adf57d41ce3727e8e7088525188f04e7a
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/welle-io/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/radio/welle-io/default.nix b/pkgs/applications/radio/welle-io/default.nix
index b2b2bd86434f..5a4ce6a9bca1 100644
--- a/pkgs/applications/radio/welle-io/default.nix
+++ b/pkgs/applications/radio/welle-io/default.nix
@@ -55,17 +55,17 @@ stdenv.mkDerivation rec {
     "-DSOAPYSDR=true"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "DAB/DAB+ Software Radio";
     homepage = "https://www.welle.io/";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       ck3d
       markuskowa
     ];
-    license = licenses.gpl2Only;
+    license = lib.licenses.gpl2Only;
     platforms = [
       "x86_64-linux"
       "i686-linux"
-    ] ++ platforms.darwin;
+    ] ++ lib.platforms.darwin;
   };
 }

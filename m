From: "Atin Bainada" <61903527+atinba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tuxguitar: format package.nix
Date: Wed, 18 Dec 2024 18:33:58 +0000
Message-ID: <366251.patch.804e5481c714@nixpkgs.nixlore.dev>
In-Reply-To: <366251@nixpkgs.nixlore.dev>
References: <366251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366251/commits/804e5481c7145458bfd64d76fee6211ef36e9721
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuxguitar/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
index 40b0664fdb20..50f38b5c51f5 100644
--- a/pkgs/by-name/tu/tuxguitar/package.nix
+++ b/pkgs/by-name/tu/tuxguitar/package.nix
@@ -67,16 +67,19 @@ stdenv.mkDerivation (finalAttrs: {
     nixos = nixosTests.tuxguitar;
   };
 
-  meta = {
+  meta = with lib; {
     description = "Multitrack guitar tablature editor";
     longDescription = ''
       TuxGuitar is a multitrack guitar tablature editor and player written
       in Java-SWT. It can open GuitarPro, PowerTab and TablEdit files.
     '';
     homepage = "https://github.com/helge17/tuxguitar";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.lgpl2;
-    maintainers = with lib.maintainers; [ ardumont atinba ];
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [
+      ardumont
+      atinba
+    ];
     platforms = [ "x86_64-linux" ];
   };
 })

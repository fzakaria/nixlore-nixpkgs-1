From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] alan_2: modernize
Date: Sun, 20 Apr 2025 03:18:13 +0000
Message-ID: <400242.patch.c65dd72f0010@nixpkgs.nixlore.dev>
In-Reply-To: <400242@nixpkgs.nixlore.dev>
References: <400242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400242/commits/c65dd72f0010b5d4f04b1389301ef0226981ac2f
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/alan/2.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/alan/2.nix b/pkgs/development/compilers/alan/2.nix
index 1a566c3c13f7..fe6530446584 100644
--- a/pkgs/development/compilers/alan/2.nix
+++ b/pkgs/development/compilers/alan/2.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
     owner = "alan-if";
     repo = "alan";
     rev = "71f23ec79f7f5d66aa5ae9fd3f9b8dae41a89f15";
-    sha256 = "066jknqz1v6sismvfxjfffl35h14v8qwgcq99ibhp08dy2fwraln";
+    hash = "sha256-lqrMnfANgQtXTAmzxzHaJMAyqHNOdrerjtrs8LGd0hg=";
   };
 
   makefile = "Makefile.unix";
@@ -28,17 +28,21 @@ stdenv.mkDerivation {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin $out/share/alan2
     cp compiler/alan $out/bin/alan2
     cp interpreter/arun $out/bin/arun2
     cp alan.readme ChangeLog $out/share/alan2
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://www.alanif.se/";
     description = "Alan interactive fiction language (legacy version)";
-    license = licenses.artistic2;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ neilmayhew ];
+    license = lib.licenses.artistic2;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ neilmayhew ];
   };
 }

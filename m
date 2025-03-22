From: "Taliyah Webb" <taliyahmail@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] dragon-drop: add linux platform to meta
Date: Sat, 22 Mar 2025 18:33:19 +0000
Message-ID: <392171.patch.97275788212e@nixpkgs.nixlore.dev>
In-Reply-To: <392171@nixpkgs.nixlore.dev>
References: <392171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392171/commits/97275788212e851dd463eae166ba6734a6f9dd9e
X-GitHub-Login: panicrune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/dragon-drop/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/dragon-drop/package.nix b/pkgs/by-name/dr/dragon-drop/package.nix
index 681f0fdee4d9..9a3f5a7e64a2 100644
--- a/pkgs/by-name/dr/dragon-drop/package.nix
+++ b/pkgs/by-name/dr/dragon-drop/package.nix
@@ -26,14 +26,15 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $out/bin/dragon-drop $out/bin/xdragon
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Simple drag-and-drop source/sink for X or Wayland (called dragon in upstream)";
     homepage = "https://github.com/mwh/dragon";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
       das_j
       taliyahwebb
     ];
     mainProgram = "dragon-drop";
+    platforms = lib.platforms.linux;
   };
 })

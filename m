From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bibata-cursors: fix meta
Date: Tue, 17 Oct 2023 00:47:11 +0000
Message-ID: <261532.patch.bc67fc6decea@nixpkgs.nixlore.dev>
In-Reply-To: <261532@nixpkgs.nixlore.dev>
References: <261532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261532/commits/bc67fc6decea9f0811e0bc250b87144626dca2df
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bibata-cursors/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bi/bibata-cursors/package.nix b/pkgs/by-name/bi/bibata-cursors/package.nix
index 4a0e8c1ef170..d3749c14a6c2 100644
--- a/pkgs/by-name/bi/bibata-cursors/package.nix
+++ b/pkgs/by-name/bi/bibata-cursors/package.nix
@@ -48,11 +48,11 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Material Based Cursor Theme";
     homepage = "https://github.com/ful1e5/Bibata_Cursor";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ rawkode AdsonCicilioti ];
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ rawkode AdsonCicilioti ];
   };
 }

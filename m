From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] matomo: add maintainer niklaskorz
Date: Wed, 15 Jan 2025 11:17:18 +0000
Message-ID: <374022.patch.e9750c60f304@nixpkgs.nixlore.dev>
In-Reply-To: <374022@nixpkgs.nixlore.dev>
References: <374022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374022/commits/e9750c60f30419dae1bc9af0d2b6a2ad2e45e1c7
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matomo/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/matomo/package.nix b/pkgs/by-name/ma/matomo/package.nix
index 395a4272da59..7954fe5009f2 100644
--- a/pkgs/by-name/ma/matomo/package.nix
+++ b/pkgs/by-name/ma/matomo/package.nix
@@ -102,21 +102,22 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Real-time web analytics application";
     mainProgram = "matomo-console";
-    license = licenses.gpl3Plus;
+    license = lib.licenses.gpl3Plus;
     homepage = "https://matomo.org/";
     changelog = "https://github.com/matomo-org/matomo/releases/tag/${finalAttrs.version}";
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
     maintainers =
-      with maintainers;
+      with lib.maintainers;
       [
         florianjacob
         sebbel
         twey
         boozedog
+        niklaskorz
       ]
-      ++ teams.flyingcircus.members;
+      ++ lib.teams.flyingcircus.members;
   };
 })

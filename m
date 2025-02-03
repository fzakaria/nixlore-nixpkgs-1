From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] matomo: add maintainer niklaskorz
Date: Mon, 03 Feb 2025 11:39:17 +0000
Message-ID: <379079.patch.ccc04a3e6c4e@nixpkgs.nixlore.dev>
In-Reply-To: <379079@nixpkgs.nixlore.dev>
References: <379079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379079/commits/ccc04a3e6c4ebb55b81f4f89b1ba3983cf8b7f64
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matomo/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/matomo/package.nix b/pkgs/by-name/ma/matomo/package.nix
index a052275774ed..c6eb6a454872 100644
--- a/pkgs/by-name/ma/matomo/package.nix
+++ b/pkgs/by-name/ma/matomo/package.nix
@@ -104,21 +104,22 @@ stdenv.mkDerivation (finalAttrs: {
         nixosTests.matomo.matomo_5;
   };
 
-  meta = with lib; {
+  meta = {
     description = "Real-time web analytics application";
     mainProgram = "matomo-console";
-    license = licenses.gpl3Plus;
+    license = lib.licenses.gpl3Plus;
     homepage = "https://matomo.org/";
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
     knownVulnerabilities = lib.optional (lib.versionOlder finalAttrs.version "5.0") "Support for Matomo 4 ended on 2024-12-19. It is recommended to upgrade to `matomo_5` instead.";
   };
 })

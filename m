From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] drawpile: use lib.cmake*, remove unused flags
Date: Thu, 25 Apr 2024 08:29:11 +0000
Message-ID: <306734.patch.bb24d4407822@nixpkgs.nixlore.dev>
In-Reply-To: <306734@nixpkgs.nixlore.dev>
References: <306734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306734/commits/bb24d440782208ce3378b6a130988e9ed56d5296
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/drawpile/default.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/graphics/drawpile/default.nix b/pkgs/applications/graphics/drawpile/default.nix
index a5e71453321b..39add1576540 100644
--- a/pkgs/applications/graphics/drawpile/default.nix
+++ b/pkgs/applications/graphics/drawpile/default.nix
@@ -61,9 +61,6 @@ let
     libsodium # ext-auth support
   ] ++ optional withSystemd systemd;
 
-  boolToFlag = bool:
-    if bool then "ON" else "OFF";
-
 in mkDerivation rec {
   pname = "drawpile";
   version = "2.2.1";
@@ -95,12 +92,11 @@ in mkDerivation rec {
   ++ optionals buildServer      serverDeps;
 
   cmakeFlags = [
-    "-Wno-dev"
-    "-DINITSYS=systemd"
-    "-DCLIENT=${boolToFlag buildClient}"
-    "-DSERVER=${boolToFlag buildServer}"
-    "-DSERVERGUI=${boolToFlag buildServerGui}"
-    "-DTOOLS=${boolToFlag buildExtraTools}"
+    (lib.cmakeFeature "INITSYS" (lib.optionalString withSystemd "systemd"))
+    (lib.cmakeBool "CLIENT" buildClient)
+    (lib.cmakeBool "SERVER" buildServer)
+    (lib.cmakeBool "SERVERGUI" buildServerGui)
+    (lib.cmakeBool "TOOLS" buildExtraTools)
   ];
 
   meta = {

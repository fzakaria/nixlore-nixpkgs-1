From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] plant-it-frontend: pin flutter to flutter329
Date: Sat, 07 Jun 2025 20:55:03 +0000
Message-ID: <414843.patch.c5dcac6cdbe1@nixpkgs.nixlore.dev>
In-Reply-To: <414843@nixpkgs.nixlore.dev>
References: <414843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414843/commits/c5dcac6cdbe1f027ebc1f484a9ca525fbd83eff8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plant-it-frontend/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pl/plant-it-frontend/package.nix b/pkgs/by-name/pl/plant-it-frontend/package.nix
index 58856e6d7db9..fa79e55612e3 100644
--- a/pkgs/by-name/pl/plant-it-frontend/package.nix
+++ b/pkgs/by-name/pl/plant-it-frontend/package.nix
@@ -1,13 +1,14 @@
 {
   lib,
-  flutter326,
+  flutter329,
   plant-it,
 }:
 
-flutter326.buildFlutterApplication {
+flutter329.buildFlutterApplication {
   pname = "plant-it-frontend";
   inherit (plant-it) version src;
-  sourceRoot = "source/frontend";
+
+  sourceRoot = "${plant-it.src.name}/frontend";
 
   targetFlutterPlatform = "web";
 
@@ -15,5 +16,6 @@ flutter326.buildFlutterApplication {
 
   meta = plant-it.meta // {
     description = "Frontend for Plant It";
+    platforms = lib.platforms.linux;
   };
 }

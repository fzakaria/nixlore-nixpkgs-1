From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notion-app: 4.6.3 -> 4.9.1
Date: Wed, 09 Apr 2025 14:10:50 +0000
Message-ID: <397387.patch.3b12dc86c510@nixpkgs.nixlore.dev>
In-Reply-To: <397387@nixpkgs.nixlore.dev>
References: <397387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397387/commits/3b12dc86c510046175ab9ee9814fd6e619b64e48
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notion-app/info.json   | 12 ++++++------
 pkgs/by-name/no/notion-app/package.nix |  4 +---
 2 files changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/no/notion-app/info.json b/pkgs/by-name/no/notion-app/info.json
index a88884f7b803..8bbde63624f3 100644
--- a/pkgs/by-name/no/notion-app/info.json
+++ b/pkgs/by-name/no/notion-app/info.json
@@ -1,12 +1,12 @@
 {
   "x86_64-darwin": {
-    "version": "4.6.3",
-    "url": "https://desktop-release.notion-static.com/Notion-4.6.3.zip",
-    "hash": "sha512-8MVCebWFInBLh8PEnm2hcCW95tncOvaIPx+MxC0xCr377fEpCAU9IlCjhUokKxw/u3sljU7Vfkxhwk/kXjh+PQ=="
+    "version": "4.9.1",
+    "url": "https://desktop-release.notion-static.com/Notion-4.9.1.zip",
+    "hash": "sha512-q32pytnWo9YIXqWFvEa7Pw2FI1S0EAR5O0O33At2l7OVCJLytdV0BavsZtMP+xhDw51TUUYnDsMzkXoTVAzaCQ=="
   },
   "aarch64-darwin": {
-    "version": "4.6.3",
-    "url": "https://desktop-release.notion-static.com/Notion-arm64-4.6.3.zip",
-    "hash": "sha512-aNMx/tZ26KXz0Wb3kajRER6Ni9raItflCCt+aQTKMz3v4SN+wkoad/aKbIugrNB30+4cxeVRJISOZMNWmQryOA=="
+    "version": "4.9.1",
+    "url": "https://desktop-release.notion-static.com/Notion-arm64-4.9.1.zip",
+    "hash": "sha512-DFgQOevvIDIq3zG0O3x3kwmDmtEtpifw0MIB7CPmuAhAix7LJwM2+FxeOXr1YlJF0MaAja5kllMWSyK993Qijw=="
   }
 }
diff --git a/pkgs/by-name/no/notion-app/package.nix b/pkgs/by-name/no/notion-app/package.nix
index 544d6454528e..bd33b998b55c 100644
--- a/pkgs/by-name/no/notion-app/package.nix
+++ b/pkgs/by-name/no/notion-app/package.nix
@@ -5,9 +5,7 @@
   unzip,
 }:
 let
-  info =
-    (builtins.fromJSON (builtins.readFile ./info.json))."${stdenvNoCC.targetPlatform.system}"
-      or (throw "notion-app: unsupported system ${stdenvNoCC.targetPlatform.system}");
+  info = (lib.importJSON ./info.json)."${stdenvNoCC.hostPlatform.parsed.cpu.name}-darwin";
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "notion-app";

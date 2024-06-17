From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] cemu: add test.version
Date: Mon, 17 Jun 2024 20:01:59 +0000
Message-ID: <320604.patch.5759f989b0a6@nixpkgs.nixlore.dev>
In-Reply-To: <320604@nixpkgs.nixlore.dev>
References: <320604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320604/commits/5759f989b0a6cbfe6dedc30fe75fc68a8b0f2421
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cemu/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ce/cemu/package.nix b/pkgs/by-name/ce/cemu/package.nix
index 5424b1823b0f..77bf4fe9447d 100644
--- a/pkgs/by-name/ce/cemu/package.nix
+++ b/pkgs/by-name/ce/cemu/package.nix
@@ -25,6 +25,7 @@
   pugixml,
   rapidjson,
   stdenv,
+  testers,
   vulkan-headers,
   vulkan-loader,
   wayland,
@@ -145,6 +146,11 @@ in stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
+    tests = {
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+      };
+    };
   };
 
   meta = {

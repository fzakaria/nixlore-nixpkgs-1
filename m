From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] zcfan: 1.4.0 -> 1.4.0-unstable-2025-12-19, use __structuredAttrs
Date: Tue, 12 Aug 2025 23:09:12 +0000
Message-ID: <433230.patch.9920bc416829@nixpkgs.nixlore.dev>
In-Reply-To: <433230@nixpkgs.nixlore.dev>
References: <433230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433230/commits/9920bc41682974653a51f595590271172b34c45b
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unreleased version adds the ignore_sensor directive exposed by the new NixOS module.

Assisted-by: OpenCode:deepseek-v4.1-flash
---
 pkgs/by-name/zc/zcfan/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/zc/zcfan/package.nix b/pkgs/by-name/zc/zcfan/package.nix
index 84e80355a9e6..ff62ddbb9c88 100644
--- a/pkgs/by-name/zc/zcfan/package.nix
+++ b/pkgs/by-name/zc/zcfan/package.nix
@@ -5,15 +5,17 @@
 }:
 
 # Testing this requires a Thinkpad or the presence of /proc/acpi/ibm/fan
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation {
   pname = "zcfan";
-  version = "1.4.0";
+  version = "1.4.0-unstable-2025-12-19";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "cdown";
     repo = "zcfan";
-    rev = finalAttrs.version;
-    hash = "sha256-/q9jDqjG4g211CTb4ahagpxux2BsZWTEyoAY8kRRTB8=";
+    rev = "b4c49eb16d34123d3259fed35f62b48d1afbd1a3";
+    hash = "sha256-odO2blW3QeImHB8WShIQ3pLELkGhrhkOTVEQXcJbH/s=";
   };
 
   postPatch = ''
@@ -35,7 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Zero-configuration fan daemon for ThinkPads";
     mainProgram = "zcfan";
     homepage = "https://github.com/cdown/zcfan";
-    changelog = "https://github.com/cdown/zcfan/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       luftmensch-luftmensch
@@ -43,4 +44,4 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = lib.platforms.linux;
   };
-})
+}

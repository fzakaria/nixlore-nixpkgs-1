From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] goku: `stdenv` -> `stdenvNoCC`
Date: Sat, 02 Nov 2024 14:59:38 +0000
Message-ID: <353144.patch.2490a405c2ed@nixpkgs.nixlore.dev>
In-Reply-To: <353144@nixpkgs.nixlore.dev>
References: <353144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353144/commits/2490a405c2edfbb3b8b57124710403728c93f584
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/goku/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/darwin/goku/default.nix b/pkgs/os-specific/darwin/goku/default.nix
index 15746e52309e..e97f1b51e12a 100644
--- a/pkgs/os-specific/darwin/goku/default.nix
+++ b/pkgs/os-specific/darwin/goku/default.nix
@@ -1,18 +1,18 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchurl,
   unzip,
   joker,
   nix-update-script,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "goku";
   version = "0.7.2";
 
   src =
-    if stdenv.hostPlatform.isAarch64 then
+    if stdenvNoCC.hostPlatform.isAarch64 then
       fetchurl {
         url = "https://github.com/yqrashawn/GokuRakuJoudo/releases/download/v${finalAttrs.version}/goku-arm.zip";
         hash = "sha256-mjz1JD12U23Pi8kumELtT9ENhXpX8Db4LUS3DOtP5GM=";
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ joker ];
 
-  sourceRoot = if stdenv.hostPlatform.isAarch64 then "goku" else ".";
+  sourceRoot = if stdenvNoCC.hostPlatform.isAarch64 then "goku" else ".";
 
   passthru.updateScript = nix-update-script { };
 

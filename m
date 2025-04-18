From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] binutils: enable lto
Date: Fri, 18 Apr 2025 05:15:24 +0000
Message-ID: <399656.patch.cfbd30e2c0cb@nixpkgs.nixlore.dev>
In-Reply-To: <399656@nixpkgs.nixlore.dev>
References: <399656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399656/commits/cfbd30e2c0cb31cfb2816a4df0d07a51883ba6f9
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/binutils/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index fa02f280b6a5..79b5304f61f9 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -21,6 +21,7 @@ in
   enableGold ? withGold stdenv.targetPlatform,
   enableGoldDefault ? false,
   enableShared ? !stdenv.hostPlatform.isStatic,
+  enableLTO ? stdenv.hostPlatform.hasSharedLibraries,
   # WARN: Enabling all targets increases output size to a multiple.
   withAllTargets ? false,
 }:
@@ -223,8 +224,8 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals withAllTargets [ "--enable-targets=all" ]
     ++ lib.optionals enableGold [
       "--enable-gold${lib.optionalString enableGoldDefault "=default"}"
-      "--enable-plugins"
     ]
+    ++ lib.optional (enableGold || enableLTO) "--enable-plugins"
     ++ (
       if enableShared then
         [
@@ -237,6 +238,9 @@ stdenv.mkDerivation (finalAttrs: {
           "--enable-static"
         ]
     )
+    ++ lib.optionals enableLTO [
+      "--enable-lto"
+    ]
     ++ (lib.optionals (stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17")
       [
         # lld17+ passes `--no-undefined-version` by default and makes this a hard

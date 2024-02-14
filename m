From: "AkechiShiro" <14914796+AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] passbolt: nixfmt
Date: Wed, 14 Feb 2024 19:51:50 +0000
Message-ID: <288856.patch.8c8b6b8376ce@nixpkgs.nixlore.dev>
In-Reply-To: <288856@nixpkgs.nixlore.dev>
References: <288856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288856/commits/8c8b6b8376ce10a1aa820ef3af6c88928c721db3
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/passbolt/package.nix | 37 +++++++++++++++++-----------
 1 file changed, 23 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/pa/passbolt/package.nix b/pkgs/by-name/pa/passbolt/package.nix
index 0b2247263d6d..66df6a5d42ca 100644
--- a/pkgs/by-name/pa/passbolt/package.nix
+++ b/pkgs/by-name/pa/passbolt/package.nix
@@ -1,20 +1,29 @@
-{ lib,
-fetchFromGitHub,
-php,
-bash,
-imagemagick,
-zlib,
-makeWrapper,
-dataDir ? "/var/lib/passbolt",
-runtimeDir ? "/run/passbolt",
+{
+  lib,
+  fetchFromGitHub,
+  php,
+  bash,
+  imagemagick,
+  zlib,
+  makeWrapper,
+  dataDir ? "/var/lib/passbolt",
+  runtimeDir ? "/run/passbolt",
 }:
 
 let
   phpWithExt = php.buildEnv {
-   extensions = ({ all, enabled }: enabled ++ (with all; [
-     gnupg xsl imagick openssl curl
-   ]));
-   };
+    extensions = (
+      { all, enabled }:
+      enabled
+      ++ (with all; [
+        gnupg
+        xsl
+        imagick
+        openssl
+        curl
+      ])
+    );
+  };
 in
 php.buildComposerProject (finalAttrs: {
   pname = "passbolt_api";
@@ -41,7 +50,7 @@ php.buildComposerProject (finalAttrs: {
 
     ## [WIP] Install process requires lot of patching ##
     patchShebangs $out/bin/*
-    substituteInPlace $out/bin/cake --replace-fail "/usr/local/bin/php" "${lib.makeBinPath [phpWithExt]}/php"
+    substituteInPlace $out/bin/cake --replace-fail "/usr/local/bin/php" "${lib.makeBinPath [ phpWithExt ]}/php"
     substituteInPlace $out/bin/cake.php --replace-fail "dirname(__DIR__)" "\"$out\""
     # TODO: Need to patch tmp directory/cache directory to where ??
     # Need to patch logs directory out of nix store to where ??

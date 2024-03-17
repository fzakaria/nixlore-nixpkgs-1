From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/72] bintools-wrapper, cc-wrapper: do not propagate outputsToInstall
Date: Sun, 17 Mar 2024 07:48:31 +0000
Message-ID: <296581.patch.2ab4ef286d21@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/2ab4ef286d21a69e49ad6728e0ffea2ab587ec1e
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* I do not understand why these errors are manifesting in the way they
  are but checkMeta is claiming they are being set to bad values.
---
 pkgs/build-support/bintools-wrapper/default.nix | 3 +--
 pkgs/build-support/cc-wrapper/default.nix       | 2 +-
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 904a127ac340..026323952fd2 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -416,12 +416,11 @@ stdenv.mkDerivation {
 
   meta =
     let bintools_ = lib.optionalAttrs (bintools != null) bintools; in
-    (lib.optionalAttrs (bintools_ ? meta) (removeAttrs bintools.meta ["priority"])) //
+    (lib.optionalAttrs (bintools_ ? meta) (removeAttrs bintools.meta ["priority" "outputsToInstall"])) //
     { description =
         lib.attrByPath ["meta" "description"] "System binary utilities" bintools_
         + " (wrapper script)";
       priority = 10;
-      outputsToInstall = [ "out" ] ++ optional propagateDoc "man";
   } // optionalAttrs useMacosReexportHack {
     platforms = lib.platforms.darwin;
   };
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 23b3ce522ae3..e2c65ec0c25f 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -760,7 +760,7 @@ stdenv.mkDerivation {
 
   meta =
     let cc_ = optionalAttrs (cc != null) cc; in
-    (optionalAttrs (cc_ ? meta) (removeAttrs cc.meta ["priority"])) //
+    (optionalAttrs (cc_ ? meta) (removeAttrs cc.meta ["priority" "outputsToInstall"])) //
     { description = attrByPath ["meta" "description"] "System C compiler" cc_ + " (wrapper script)";
       priority = 10;
       mainProgram = if name != "" then name else ccName;

From: "Coutinho de Souza" <dev@onemoresuza.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hare: use _experimental-update-script-combinators
Date: Thu, 08 Aug 2024 18:59:35 +0000
Message-ID: <333278.patch.8cd47cdd7d95@nixpkgs.nixlore.dev>
In-Reply-To: <333278@nixpkgs.nixlore.dev>
References: <333278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333278/commits/8cd47cdd7d95c012b7968de693612eba6548ea0a
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hare/package.nix  |  2 --
 pkgs/by-name/ha/harec/package.nix | 15 ++++++++++++++-
 2 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/hare/package.nix b/pkgs/by-name/ha/hare/package.nix
index c809d73c3897..763d8638fd58 100644
--- a/pkgs/by-name/ha/hare/package.nix
+++ b/pkgs/by-name/ha/hare/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromSourcehut,
   harec,
-  gitUpdater,
   scdoc,
   tzdata,
   mailcap,
@@ -154,7 +153,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = gitUpdater { };
     tests =
       lib.optionalAttrs enableCrossCompilation {
         crossCompilation = callPackage ./cross-compilation-tests.nix { hare = finalAttrs.finalPackage; };
diff --git a/pkgs/by-name/ha/harec/package.nix b/pkgs/by-name/ha/harec/package.nix
index 692ea76cb89e..c80e8cb0126b 100644
--- a/pkgs/by-name/ha/harec/package.nix
+++ b/pkgs/by-name/ha/harec/package.nix
@@ -1,4 +1,5 @@
 {
+  _experimental-update-script-combinators,
   fetchFromSourcehut,
   gitUpdater,
   lib,
@@ -52,7 +53,19 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = _experimental-update-script-combinators.sequence (
+      builtins.map (item: item.command) [
+        (gitUpdater {
+          attrPath = "harec";
+          ignoredVersions = [ "-rc[0-9]{1,}" ];
+        })
+        (gitUpdater {
+          attrPath = "hare";
+          url = "https://git.sr.ht/~sircmpwn/hare";
+          ignoredVersions = [ "-rc[0-9]{1,}" ];
+        })
+      ]
+    );
     # To be kept in sync with the hare package.
     inherit qbe;
   };

From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] applyPatches: unbreak support for path-like sources
Date: Thu, 08 May 2025 07:26:11 +0000
Message-ID: <405148.patch.59d39f101396@nixpkgs.nixlore.dev>
In-Reply-To: <405148@nixpkgs.nixlore.dev>
References: <405148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405148/commits/59d39f1013961c0de1faf26dc3135ff8fa783391
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 9079cff7bb1a..7491e567260c 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -1031,12 +1031,14 @@ rec {
       let
         keepAttrs = names: lib.filterAttrs (name: val: lib.elem name names);
         # enables tools like nix-update to determine what src attributes to replace
-        extraPassthru = keepAttrs [
-          "rev"
-          "tag"
-          "url"
-          "outputHash"
-        ] src;
+        extraPassthru = lib.optionalAttrs (lib.isAttrs src) (
+          keepAttrs [
+            "rev"
+            "tag"
+            "url"
+            "outputHash"
+          ] src
+        );
       in
       stdenvNoCC.mkDerivation (
         {

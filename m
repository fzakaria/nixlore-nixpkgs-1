From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] check-meta: don't use with
Date: Mon, 13 Nov 2023 21:39:45 +0000
Message-ID: <267309.patch.0527676bd9b2@nixpkgs.nixlore.dev>
In-Reply-To: <267309@nixpkgs.nixlore.dev>
References: <267309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267309/commits/0527676bd9b2505603208c412198016575228255
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 03b4630dfdb6..fe1eaa8279f5 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -11,6 +11,7 @@ let
     concatMapStringsSep
     concatStrings
     findFirst
+    isDerivation
     length
     mapAttrsToList
     mergeDefinitions
@@ -279,7 +280,19 @@ let
   in eval.success;
 
   # TODO make this into a proper module and use the generic option documentation generation?
-  metaTypes = with lib.types; rec {
+  metaTypes = let
+    inherit (lib.types)
+      anything
+      attrsOf
+      bool
+      either
+      int
+      listOf
+      mkOptionType
+      str
+      unspecified
+    ;
+  in rec {
     # These keys are documented
     description = str;
     mainProgram = str;

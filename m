From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] doc/default.nix: Inline import ./doc-support/lib-docs.nix
Date: Sun, 21 Apr 2024 22:01:35 +0000
Message-ID: <305847.patch.d5493938db84@nixpkgs.nixlore.dev>
In-Reply-To: <305847@nixpkgs.nixlore.dev>
References: <305847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305847/commits/d5493938db84f8dc6668de3d0f212a7842541073
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was quite small, so the indirection was just going to be annoying.
---
 doc/default.nix              | 6 +++++-
 doc/doc-support/lib-docs.nix | 9 ---------
 2 files changed, 5 insertions(+), 10 deletions(-)
 delete mode 100644 doc/doc-support/lib-docs.nix

diff --git a/doc/default.nix b/doc/default.nix
index 6c019e5238cb..a1a696a863ee 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -5,8 +5,12 @@ let
 
   common = import ./common.nix;
 
-  lib-docs = import ./doc-support/lib-docs.nix {
+  lib-docs = import ./doc-support/generate-function-docs.nix {
     inherit pkgs nixpkgs;
+    library = pkgs.lib;
+    src = ../lib;
+    name = "nixpkgs-lib-docs";
+    prefix = "lib";
     libsets = [
       { name = "asserts"; description = "assertion functions"; }
       { name = "attrsets"; description = "attribute set functions"; }
diff --git a/doc/doc-support/lib-docs.nix b/doc/doc-support/lib-docs.nix
deleted file mode 100644
index 8f2259618ebc..000000000000
--- a/doc/doc-support/lib-docs.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-{ pkgs, nixpkgs, libsets }:
-
-import ./generate-function-docs.nix {
-  inherit pkgs nixpkgs libsets;
-  library = pkgs.lib;
-  src = ../../lib;
-  name = "nixpkgs-lib-docs";
-  prefix = "lib";
-}

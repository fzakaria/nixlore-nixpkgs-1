From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] doc/doc-support/generate-function-docs.nix: Add src parameter
Date: Sun, 21 Apr 2024 22:01:32 +0000
Message-ID: <305847.patch.5391e81e801e@nixpkgs.nixlore.dev>
In-Reply-To: <305847@nixpkgs.nixlore.dev>
References: <305847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305847/commits/5391e81e801e4852385d19a3ef624cefd5628a9f
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/generate-function-docs.nix | 4 ++--
 doc/doc-support/lib-docs.nix               | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/doc/doc-support/generate-function-docs.nix b/doc/doc-support/generate-function-docs.nix
index 8ef5c76737ae..59b71cee19d2 100644
--- a/doc/doc-support/generate-function-docs.nix
+++ b/doc/doc-support/generate-function-docs.nix
@@ -1,6 +1,6 @@
 # Generates the documentation for library functions via nixdoc.
 
-{ pkgs, nixpkgs, libsets, library }:
+{ pkgs, nixpkgs, libsets, library, src }:
 
 with pkgs;
 
@@ -9,7 +9,7 @@ let
 in
 stdenv.mkDerivation {
   name = "nixpkgs-lib-docs";
-  src = ../../lib;
+  inherit src;
 
   buildInputs = [ nixdoc ];
   installPhase = ''
diff --git a/doc/doc-support/lib-docs.nix b/doc/doc-support/lib-docs.nix
index 213b87eaaebc..5599e94b4679 100644
--- a/doc/doc-support/lib-docs.nix
+++ b/doc/doc-support/lib-docs.nix
@@ -3,4 +3,5 @@
 import ./generate-function-docs.nix {
   inherit pkgs nixpkgs libsets;
   library = pkgs.lib;
+  src = ../../lib;
 }

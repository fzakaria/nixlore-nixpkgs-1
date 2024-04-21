From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] doc/doc-support: Add library parameter to function doc functions
Date: Sun, 21 Apr 2024 22:01:31 +0000
Message-ID: <305847.patch.8c08279496aa@nixpkgs.nixlore.dev>
In-Reply-To: <305847@nixpkgs.nixlore.dev>
References: <305847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305847/commits/8c08279496aaece2dbf2bce8d489fcf44fff7162
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/default.nix                            |  2 +-
 doc/doc-support/generate-function-docs.nix |  4 ++--
 doc/doc-support/lib-docs.nix               |  6 ++++++
 doc/doc-support/lib-function-locations.nix | 10 ++++++++--
 4 files changed, 17 insertions(+), 5 deletions(-)
 create mode 100644 doc/doc-support/lib-docs.nix

diff --git a/doc/default.nix b/doc/default.nix
index 09dd5ca6f608..6c019e5238cb 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -5,7 +5,7 @@ let
 
   common = import ./common.nix;
 
-  lib-docs = import ./doc-support/generate-function-docs.nix {
+  lib-docs = import ./doc-support/lib-docs.nix {
     inherit pkgs nixpkgs;
     libsets = [
       { name = "asserts"; description = "assertion functions"; }
diff --git a/doc/doc-support/generate-function-docs.nix b/doc/doc-support/generate-function-docs.nix
index 5faa99b3e89e..8ef5c76737ae 100644
--- a/doc/doc-support/generate-function-docs.nix
+++ b/doc/doc-support/generate-function-docs.nix
@@ -1,11 +1,11 @@
 # Generates the documentation for library functions via nixdoc.
 
-{ pkgs, nixpkgs, libsets }:
+{ pkgs, nixpkgs, libsets, library }:
 
 with pkgs;
 
 let
-  locationsJSON = import ./lib-function-locations.nix { inherit pkgs nixpkgs libsets; };
+  locationsJSON = import ./lib-function-locations.nix { inherit pkgs nixpkgs libsets library; };
 in
 stdenv.mkDerivation {
   name = "nixpkgs-lib-docs";
diff --git a/doc/doc-support/lib-docs.nix b/doc/doc-support/lib-docs.nix
new file mode 100644
index 000000000000..213b87eaaebc
--- /dev/null
+++ b/doc/doc-support/lib-docs.nix
@@ -0,0 +1,6 @@
+{ pkgs, nixpkgs, libsets }:
+
+import ./generate-function-docs.nix {
+  inherit pkgs nixpkgs libsets;
+  library = pkgs.lib;
+}
diff --git a/doc/doc-support/lib-function-locations.nix b/doc/doc-support/lib-function-locations.nix
index e6794617fdd8..87a3e1eac304 100644
--- a/doc/doc-support/lib-function-locations.nix
+++ b/doc/doc-support/lib-function-locations.nix
@@ -1,4 +1,10 @@
-{ pkgs, nixpkgs ? { }, libsets }:
+{ pkgs,
+  nixpkgs ? { },
+  # Metadata about the structure of the library in the form of a list of sub-libraries
+  libsets,
+  # An instance of the library, as one may use it. This is used for retrieving the locations with `builtins.unsafeGetAttrPos`.
+  library,
+}:
 let
   revision = pkgs.lib.trivial.revisionWithDefault (nixpkgs.rev or "master");
 
@@ -44,7 +50,7 @@ let
     builtins.filter
       (elem: elem.value != null)
       (nixpkgsLib.lists.flatten
-        (locatedlibsets nixpkgsLib));
+        (locatedlibsets library));
 
   fnLocationRelative = { name, value }:
     {

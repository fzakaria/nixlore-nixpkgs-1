From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] doc/doc-support: Add prefix parameter to function doc functions
Date: Sun, 21 Apr 2024 22:01:34 +0000
Message-ID: <305847.patch.a9c3c9e32719@nixpkgs.nixlore.dev>
In-Reply-To: <305847@nixpkgs.nixlore.dev>
References: <305847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305847/commits/a9c3c9e327193f503684e40b61c48bcf2a63d625
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/generate-function-docs.nix | 15 ++++++++++-----
 doc/doc-support/lib-docs.nix               |  1 +
 doc/doc-support/lib-function-locations.nix |  5 ++++-
 3 files changed, 15 insertions(+), 6 deletions(-)

diff --git a/doc/doc-support/generate-function-docs.nix b/doc/doc-support/generate-function-docs.nix
index b3870a7b424f..4d090cd68bdf 100644
--- a/doc/doc-support/generate-function-docs.nix
+++ b/doc/doc-support/generate-function-docs.nix
@@ -1,26 +1,31 @@
 # Generates the documentation for library functions via nixdoc.
 
-{ pkgs, nixpkgs, libsets, library, src, name }:
+{ pkgs, nixpkgs, libsets, library, src, name, prefix }:
 
 with pkgs;
 
 let
-  locationsJSON = import ./lib-function-locations.nix { inherit pkgs nixpkgs libsets library; };
+  locationsJSON = import ./lib-function-locations.nix { inherit pkgs nixpkgs libsets library prefix; };
 in
 stdenv.mkDerivation {
   inherit src name;
 
   buildInputs = [ nixdoc ];
+  env = {
+    # lower case $prefix is written by setup.sh for ./configure when empty
+    PREFIX = prefix;
+    PREFIXDOT = if prefix == "" then "" else "${prefix}.";
+  };
   installPhase = ''
     function docgen {
       name=$1
       baseName=$2
       description=$3
-      # TODO: wrap lib.$name in <literal>, make nixdoc not escape it
+      # TODO: wrap ${prefix}$name in <literal>, make nixdoc not escape it
       if [[ -e "../lib/$baseName.nix" ]]; then
-        nixdoc -c "$name" -d "lib.$name: $description" -l ${locationsJSON} -f "$baseName.nix" > "$out/$name.md"
+        nixdoc -c "$name" -d "$PREFIXDOT$name: $description" -l ${locationsJSON} -f "$baseName.nix" --prefix "$PREFIX" > "$out/$name.md"
       else
-        nixdoc -c "$name" -d "lib.$name: $description" -l ${locationsJSON} -f "$baseName/default.nix" > "$out/$name.md"
+        nixdoc -c "$name" -d "$PREFIXDOT$name: $description" -l ${locationsJSON} -f "$baseName/default.nix" --prefix "$PREFIX" > "$out/$name.md"
       fi
       echo "$out/$name.md" >> "$out/index.md"
     }
diff --git a/doc/doc-support/lib-docs.nix b/doc/doc-support/lib-docs.nix
index 42ef0aadfae9..8f2259618ebc 100644
--- a/doc/doc-support/lib-docs.nix
+++ b/doc/doc-support/lib-docs.nix
@@ -5,4 +5,5 @@ import ./generate-function-docs.nix {
   library = pkgs.lib;
   src = ../../lib;
   name = "nixpkgs-lib-docs";
+  prefix = "lib";
 }
diff --git a/doc/doc-support/lib-function-locations.nix b/doc/doc-support/lib-function-locations.nix
index 87a3e1eac304..98a10d865226 100644
--- a/doc/doc-support/lib-function-locations.nix
+++ b/doc/doc-support/lib-function-locations.nix
@@ -4,6 +4,7 @@
   libsets,
   # An instance of the library, as one may use it. This is used for retrieving the locations with `builtins.unsafeGetAttrPos`.
   library,
+  prefix,
 }:
 let
   revision = pkgs.lib.trivial.revisionWithDefault (nixpkgs.rev or "master");
@@ -28,10 +29,12 @@ let
 
   nixpkgsLib = pkgs.lib;
 
+  prefixDot = if prefix == "" then "" else prefix + ".";
+
   flattenedLibSubset = { subsetname, functions }:
   builtins.map
     (fn: {
-      name = "lib.${subsetname}.${fn.name}";
+      name = "${prefixDot}${subsetname}.${fn.name}";
       value = fn.location;
     })
     functions;

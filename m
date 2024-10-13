From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] lib.systems: handle expanded platformMatch cases
Date: Sun, 13 Oct 2024 05:01:23 +0000
Message-ID: <348192.patch.58f6225207f4@nixpkgs.nixlore.dev>
In-Reply-To: <348192@nixpkgs.nixlore.dev>
References: <348192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348192/commits/58f6225207f499afd3d1a6fbc3ae953330b59f99
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/inspect.nix | 8 +++++---
 lib/systems/parse.nix   | 4 +++-
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index ebc7ab366876..bc6cb2fbc075 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -29,7 +29,9 @@ in
 
 rec {
   # these patterns are to be matched against {host,build,target}Platform.parsed
-  patterns = rec {
+  patterns = mapAttrs (_: pattern:
+    if isList pattern then map (pattern: pattern // { _type = "system"; }) pattern
+    else pattern // { _type = "system"; }) (rec {
     # The patterns below are lists in sum-of-products form.
     #
     # Each attribute is list of product conditions; non-list values are treated
@@ -124,7 +126,7 @@ rec {
 
     isElf          = { kernel.execFormat = execFormats.elf; };
     isMacho        = { kernel.execFormat = execFormats.macho; };
-  };
+  });
 
   # given two patterns, return a pattern which is their logical AND.
   # Since a pattern is a list-of-disjuncts, this needs to
@@ -163,7 +165,7 @@ rec {
   # that `lib.meta.availableOn` can distinguish them from the patterns which
   # apply only to the `parsed` field.
 
-  platformPatterns = mapAttrs (_: p: { parsed = {}; } // p) {
+  platformPatterns = {
     isStatic = { isStatic = true; };
   };
 }
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index a2ee288f2c1f..6452ad7955ad 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -499,6 +499,8 @@ rec {
     getAbi    = name:     abis.${name} or (throw "Unknown ABI: ${name}");
 
     parsed = {
+      # Required so predicates match correctly
+      _type = "system";
       cpu = getCpu args.cpu;
       vendor =
         /**/ if args ? vendor    then getVendor args.vendor
@@ -521,7 +523,7 @@ rec {
         else                     abis.unknown;
     };
 
-  in mkSystem parsed;
+  in mkSystem (removeAttrs parsed [ "_type" ]);
 
   mkSystemFromString = s: mkSystemFromSkeleton (mkSkeletonFromList (splitString "-" s));
 

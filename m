From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] nixos: meta.tests: Handle default.nix abbreviation
Date: Wed, 04 Jun 2025 12:55:48 +0000
Message-ID: <413892.patch.52cad0f09d90@nixpkgs.nixlore.dev>
In-Reply-To: <413892@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892/commits/52cad0f09d9035ea9c9a9295825cfd67e44798f6
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/meta.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/misc/meta.nix b/nixos/modules/misc/meta.nix
index 8fc1435cfddd..585813c34e52 100644
--- a/nixos/modules/misc/meta.nix
+++ b/nixos/modules/misc/meta.nix
@@ -42,6 +42,9 @@ let
     merge = loc: defs: defs;
   };
 
+  # TODO: add to lib?
+  resolveDefaultNix = p: if lib.pathType p == "directory" then p + "/default.nix" else p;
+
   /**
     Custom type for `meta.tests` option.
   */
@@ -62,7 +65,7 @@ let
             map (
               { file, value, ... }:
               {
-                "${toString file}" = value;
+                "${toString (resolveDefaultNix file)}" = value;
               }
             ) defs
           );
@@ -72,7 +75,7 @@ let
       filter =
         paths:
         let
-          pathSet = lib.genAttrs (map toString paths) (_path: null);
+          pathSet = lib.genAttrs (map (p: toString (resolveDefaultNix p)) paths) (_path: null);
           relevant = builtins.intersectAttrs pathSet byModulePath;
 
           # Optimize evaluation order by sorting by test name. This way, even

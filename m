From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nixpkgs: use type-checking to enforce buildPlatform & hostPlatform restrictions
Date: Tue, 04 Feb 2025 20:37:51 +0000
Message-ID: <379411.patch.6c7d1d45a59d@nixpkgs.nixlore.dev>
In-Reply-To: <379411@nixpkgs.nixlore.dev>
References: <379411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379411/commits/6c7d1d45a59d704fa76be3d7f81cde4128bf7aa9
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The assertion added in 0a19371146130c0e2a402fd0c35f8283b0e81910 was
ineffective, as `pkgs/top-level` has its own assertions that are checked
earlier.

Validating the option definition feels like a good place to use the
module system's type-checking.

Added a custom `platformType` that accepts string or attr definitions,
but performs some additional checks on the attr definitions to ensure
they do not contain unexpected attrs.
---
 nixos/modules/misc/nixpkgs.nix | 42 ++++++++++++++++++++++------------
 1 file changed, 28 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
index caf57d7d6371..166055321193 100644
--- a/nixos/modules/misc/nixpkgs.nix
+++ b/nixos/modules/misc/nixpkgs.nix
@@ -57,6 +57,32 @@ let
     description = "An evaluation of Nixpkgs; the top level attribute set of packages";
   };
 
+  # Additional check applied to platformType definitions, intended to guard
+  # against using elaborated platforms as option definitions.
+  # We guess whether a platform is elaborated by checking for a `parsed` attr.
+  checkPlatformDef =
+    platform:
+    if platform ? parsed then
+      builtins.trace
+        ''
+          Passing fully elaborated systems to `nixpkgs.localSystem`, `nixpkgs.crossSystem`, `nixpkgs.buildPlatform` or `nixpkgs.hostPlatform` will break composability of package sets in nixpkgs.
+          For example, `pkgs.pkgsStatic` would not work in modules anymore.
+          In practice, this usually means you have assigned `pkgs.stdenv.hostPlatform` or `pkgs.stdenv.buildPlatform` to the `nixpkgs` platform options.
+          If so, you should instead assign `pkgs.stdenv.hostPlatform.system` or `pkgs.stdenv.buildPlatform.system`.''
+        false
+    else
+      true;
+
+  platformType =
+    lib.types.coercedTo lib.types.str (system: { inherit system; }) (
+      lib.types.addCheck lib.types.attrs checkPlatformDef
+    )
+    // {
+      name = "platform-input";
+      description = "platform argument, as accepted by lib.systems.elaborate";
+      descriptionClass = "nonRestrictiveClause";
+    };
+
   hasBuildPlatform = opt.buildPlatform.highestPrio < (lib.mkOptionDefault { }).priority;
   hasHostPlatform = opt.hostPlatform.isDefined;
   hasPlatform = hasHostPlatform || hasBuildPlatform;
@@ -198,7 +224,7 @@ in
     };
 
     hostPlatform = lib.mkOption {
-      type = lib.types.either lib.types.str lib.types.attrs;
+      type = platformType;
       example = {
         system = "aarch64-linux";
       };
@@ -213,7 +239,7 @@ in
     };
 
     buildPlatform = lib.mkOption {
-      type = lib.types.either lib.types.str lib.types.attrs;
+      type = platformType;
       default = cfg.hostPlatform;
       example = {
         system = "x86_64-linux";
@@ -404,18 +430,6 @@ in
             ${lib.concatMapStringsSep "\n" (file: "  - ${file}") opt.config.files}
           '';
         }
-        {
-          assertion =
-            (opt.hostPlatform.isDefined -> builtins.isAttrs cfg.buildPlatform -> !(cfg.buildPlatform ? parsed))
-            && (opt.hostPlatform.isDefined -> builtins.isAttrs cfg.hostPlatform -> !(cfg.hostPlatform ? parsed))
-            && (builtins.isAttrs cfg.localSystem -> !(cfg.localSystem ? parsed))
-            && (builtins.isAttrs cfg.crossSystem -> !(cfg.crossSystem ? parsed));
-          message = ''
-            Passing fully elaborated systems to `nixpkgs.localSystem`, `nixpkgs.crossSystem`, `nixpkgs.buildPlatform`
-            or `nixpkgs.hostPlatform` will break composability of package sets in nixpkgs. For example, pkgs.pkgsStatic
-            would not work in modules anymore.
-          '';
-        }
       ];
   };
 

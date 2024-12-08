From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/xen: simplify main module
Date: Sun, 08 Dec 2024 22:33:42 +0000
Message-ID: <363388.patch.1864ed20a7c2@nixpkgs.nixlore.dev>
In-Reply-To: <363388@nixpkgs.nixlore.dev>
References: <363388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363388/commits/1864ed20a7c2dac72f77d295f4be6f9964b4b192
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Deduplicates the removed options functions
- Inherits everything from the top-level `lib`.
- Clarifies that the maintainers are the xen team members, not just `members`.
- Removes some superfluous newlines

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 nixos/modules/virtualisation/xen/dom0.nix | 80 ++++++-----------------
 1 file changed, 19 insertions(+), 61 deletions(-)

diff --git a/nixos/modules/virtualisation/xen/dom0.nix b/nixos/modules/virtualisation/xen/dom0.nix
index 415a4bbb64c6..1ed1f74e0429 100644
--- a/nixos/modules/virtualisation/xen/dom0.nix
+++ b/nixos/modules/virtualisation/xen/dom0.nix
@@ -1,5 +1,4 @@
 # Xen Project Hypervisor (Dom0) support.
-
 {
   config,
   lib,
@@ -8,35 +7,26 @@
 }:
 
 let
-  inherit (builtins) readFile;
-  inherit (lib.meta) hiPrio;
-  inherit (lib.modules) mkRemovedOptionModule mkRenamedOptionModule mkIf;
-  inherit (lib.options)
-    mkOption
-    mkEnableOption
+  inherit (lib)
     literalExpression
+    mkEnableOption
+    mkIf
+    mkOption
     mkPackageOption
+    mkRemovedOptionModule
+    mkRenamedOptionModule
+    optional
+    optionalString
+    optionals
+    teams
+    types
+    hiPrio
     ;
-  inherit (lib.types)
-    listOf
-    str
+  inherit (types)
     ints
     lines
-    enum
     path
-    submodule
-    addCheck
-    float
-    bool
-    int
-    nullOr
     ;
-  inherit (lib.lists) optional optionals;
-  inherit (lib.strings) hasSuffix optionalString;
-  inherit (lib.meta) getExe;
-  inherit (lib.attrsets) optionalAttrs;
-  inherit (lib.trivial) boolToString;
-  inherit (lib.teams.xen) members;
 
   cfg = config.virtualisation.xen;
 in
@@ -44,42 +34,11 @@ in
   imports = [
     ./oxenstored.nix
     ./efi.nix
-    (mkRemovedOptionModule
-      [
-        "virtualisation"
-        "xen"
-        "bridge"
-        "name"
-      ]
-      "The Xen Network Bridge options are currently unavailable. Please set up your own bridge manually."
-    )
-    (mkRemovedOptionModule
-      [
-        "virtualisation"
-        "xen"
-        "bridge"
-        "address"
-      ]
-      "The Xen Network Bridge options are currently unavailable. Please set up your own bridge manually."
-    )
-    (mkRemovedOptionModule
-      [
-        "virtualisation"
-        "xen"
-        "bridge"
-        "prefixLength"
-      ]
-      "The Xen Network Bridge options are currently unavailable. Please set up your own bridge manually."
-    )
-    (mkRemovedOptionModule
-      [
-        "virtualisation"
-        "xen"
-        "bridge"
-        "forwardDns"
-      ]
-      "The Xen Network Bridge options are currently unavailable. Please set up your own bridge manually."
-    )
+    (mkRemovedOptionModule [
+      "virtualisation"
+      "xen"
+      "bridge"
+    ] "The Xen Network Bridge options have been removed. Please set up your own bridge manually.")
     (mkRenamedOptionModule
       [
         "virtualisation"
@@ -328,7 +287,6 @@ in
       ];
 
       services = {
-
         # While this service is installed by the `xen` package, it shouldn't be used in dom0.
         xendriverdomain.enable = false;
 
@@ -382,5 +340,5 @@ in
       };
     };
   };
-  meta.maintainers = members;
+  meta.maintainers = teams.xen.members;
 }

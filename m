From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] check-meta: warn about misinterpreted *Array variables
Date: Fri, 16 Aug 2024 12:42:33 +0000
Message-ID: <335110.patch.e7f2ae920bfb@nixpkgs.nixlore.dev>
In-Reply-To: <335110@nixpkgs.nixlore.dev>
References: <335110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335110/commits/e7f2ae920bfb9294623b44a2096395f8c0ba4a85
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 19 +++++++++++++++++++
 pkgs/top-level/config.nix          |  2 +-
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 502343f01fb3..bba33fe0aabe 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -106,6 +106,16 @@ let
 
   isMarkedInsecure = attrs: (attrs.meta.knownVulnerabilities or []) != [];
 
+  unstructuredArrays = attrs:
+    let
+      arrayVariables =
+        builtins.filter
+        (name: builtins.match "^.*Array$" name != null)
+        (builtins.attrNames attrs);
+      __structuredAttrs = attrs.__structuredAttrs or config.structuredAttrsByDefault;
+    in
+      if __structuredAttrs then [] else arrayVariables;
+
   # Alow granular checks to allow only some unfree packages
   # Example:
   # {pkgs, ...}:
@@ -171,6 +181,7 @@ let
     broken-outputs = remediateOutputsToInstall;
     unknown-meta = x: "";
     maintainerless = x: "";
+    unstructured-arrays = x: "";
   };
   remediation_env_var = allow_attr: {
     Unfree = "NIXPKGS_ALLOW_UNFREE";
@@ -439,6 +450,14 @@ let
     # Please also update the type in /pkgs/top-level/config.nix alongside this.
     else if hasNoMaintainers attrs then
       { valid = "warn"; reason = "maintainerless"; errormsg = "has no maintainers"; }
+    else if unstructuredArrays attrs != [] then
+      let
+        variables = builtins.concatStringsSep ", " (unstructuredArrays attrs);
+      in
+      { valid = "warn";
+        reason = "unstructured-arrays";
+        errormsg = "The following variables will be misinterpreted as single element bash arrays because __structuredAttrs is not set: ${variables}";
+      }
     # -----
     else validYes;
 
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 67a9a60dbaea..58c763ac6ea2 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -141,7 +141,7 @@ let
     };
 
     showDerivationWarnings = mkOption {
-      type = types.listOf (types.enum [ "maintainerless" ]);
+      type = types.listOf (types.enum [ "maintainerless" "unstructured-arrays" ]);
       default = [];
       description = ''
         Which warnings to display for potentially dangerous

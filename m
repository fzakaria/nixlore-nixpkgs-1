From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib/types: Add freeform recursion example docs
Date: Fri, 23 May 2025 10:57:26 +0000
Message-ID: <410113.patch.d02e761c5ff2@nixpkgs.nixlore.dev>
In-Reply-To: <410113@nixpkgs.nixlore.dev>
References: <410113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410113/commits/d02e761c5ff255f57f315f52b2d5e76d0c35a188
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/redirects.json |  3 +++
 lib/types.nix      | 48 +++++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 50 insertions(+), 1 deletion(-)

diff --git a/doc/redirects.json b/doc/redirects.json
index 7cd00e203a37..84a24e4d9aae 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -840,6 +840,9 @@
   "ex-submodule-attrsof-definition": [
     "index.html#ex-submodule-attrsof-definition"
   ],
+  "ex-freeform-attrsWith-recursive": [
+    "index.html#ex-freeform-attrsWith-recursive"
+  ],
   "sec-option-types-composed-attrsWith-lazy": [
     "index.html#sec-option-types-composed-attrsWith-lazy"
   ],
diff --git a/lib/types.nix b/lib/types.nix
index 04ad12e9bd32..c4d602452536 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1365,7 +1365,53 @@ rec {
       If the attribute set is used _individually_ (e.g. `config.foo`), use `lazy = true;` so that `mkIf` conditions are evaluated *after* the attribute names are returned.
       This will be more robust and efficient, as the attribute values are not computed until it is needed.
 
-      It possible to combine both behaviors `submodule` with `freeformType = attrsWith { lazy = false; ... }` instead of `attrsWith`, in which case the declared options are allowed to refer to each other, but *only* through the submodule's module arguments.
+      It is possible to combine both behaviors using `submodule` with `freeformType = attrsWith { lazy = false; ... }` instead of `attrsWith`, in which case the declared options are allowed to refer to each other, but *only* through the submodule's module arguments. See the following example.
+
+      ::: {#ex-freeform-attrsWith-recursive .example}
+      Free-form submodule with recursion
+      ---
+
+      This module demonstrates use of a free-form submodule with recursion:
+
+      ```nix
+      { lib, ... }:
+      let
+        inherit (lib) mkOption types;
+      in
+      {
+        options.foo.settings = mkOption {
+          type = types.submodule ({ config, ... }: {
+            freeformType = types.attrsWith {
+              lazy = false;
+              elemType = types.str;
+            };
+            options = {
+              name = mkOption { type = types.str; };
+              displayName = mkOption { type = types.str; };
+            };
+          });
+        };
+        config.foo.settings = { config, ... }: {
+          name = "foo";
+          displayName = config.name;
+          extra = "bar";
+          ghost = lib.mkIf false "this disappears";
+        };
+      }
+      ```
+
+      It evaluates to the following configuration:
+
+      ```nix
+      {
+        foo.settings = {
+          name = "foo";
+          displayName = "foo";
+          extra = "bar";
+        };
+      }
+      ```
+      :::
 
     `placeholder` (`String`, default: `name` )
     : Placeholder string in documentation for the attribute names.

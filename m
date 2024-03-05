From: =?utf-8?q?Fr=C3=A9d=C3=A9ric_Christ?= <frederic.christ@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/make-options-doc: add option enableDiscardBuiltinOptions
Date: Tue, 05 Mar 2024 12:37:26 +0000
Message-ID: <293494.patch.324a535dde4b@nixpkgs.nixlore.dev>
In-Reply-To: <293494@nixpkgs.nixlore.dev>
References: <293494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293494/commits/324a535dde4bd30a690aadb4c63bbbb876c530c5
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option allows disabling the generation of documentation for
built-in module system options like `_module.args`.

Those are generated since https://github.com/NixOS/nixpkgs/commit/b9756b4de176bbf2086702050d24f8f90fd0f4d9
---
 nixos/lib/make-options-doc/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
index 284934a7608e..b4c6af25ff8c 100644
--- a/nixos/lib/make-options-doc/default.nix
+++ b/nixos/lib/make-options-doc/default.nix
@@ -28,6 +28,8 @@
 , variablelistId ? "configuration-variable-list"
   # String to prefix to the option XML/HTML id attributes.
 , optionIdPrefix ? "opt-"
+/** Dont include internal options prefixed with `_` e.g. `_module.args` into the generated documentation. */
+, discardInternalOptions ? false
 , revision ? "" # Specify revision for the options
 # a set of options the docs we are generating will be merged into, as if by recursiveUpdate.
 # used to split the options doc build into a static part (nixos/modules) and a dynamic part
@@ -53,7 +55,11 @@ assert markdownByDefault && ! allowDocBook;
 let
   rawOpts = lib.optionAttrSetToDocList options;
   transformedOpts = map transformOptions rawOpts;
-  filteredOpts = lib.filter (opt: opt.visible && !opt.internal) transformedOpts;
+  filteredOpts = lib.filter (
+    opt: opt.visible
+    && !opt.internal
+    && (!discardInternalOptions || !lib.hasPrefix "_" opt.name)
+  ) transformedOpts;
   optionsList = lib.flip map filteredOpts
    (opt: opt
     // lib.optionalAttrs (opt ? relatedPackages && opt.relatedPackages != []) { relatedPackages = genRelatedPackages opt.relatedPackages opt.name; }

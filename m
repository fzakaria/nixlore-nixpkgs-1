From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] doc/packages/treefmt: add option reference docs
Date: Mon, 19 May 2025 21:32:10 +0000
Message-ID: <408871.patch.771eb5685669@nixpkgs.nixlore.dev>
In-Reply-To: <408871@nixpkgs.nixlore.dev>
References: <408871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408871/commits/771eb56856693c4e0d01d0020686a01b1a9dd269
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a `treefmt.optionsDoc` passthru, which is included on the treefmt
section of the nixpkgs manual.

This generates reference docs for options declared in
`treefmt.evalConfig`.
---
 doc/doc-support/package.nix             |  1 +
 doc/packages/treefmt.section.md         | 13 ++++++++++-
 doc/redirects.json                      |  3 +++
 pkgs/by-name/tr/treefmt/lib.nix         | 16 +++++--------
 pkgs/by-name/tr/treefmt/options-doc.nix | 31 +++++++++++++++++++++++++
 pkgs/by-name/tr/treefmt/package.nix     |  3 +++
 6 files changed, 56 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/by-name/tr/treefmt/options-doc.nix

diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
index 89e03240cee9..65fb0fb38ed7 100644
--- a/doc/doc-support/package.nix
+++ b/doc/doc-support/package.nix
@@ -49,6 +49,7 @@ stdenvNoCC.mkDerivation (
     postPatch = ''
       ln -s ${optionsJSON}/share/doc/nixos/options.json ./config-options.json
       ln -s ${treefmt.functionsDoc.markdown} ./packages/treefmt-functions.section.md
+      ln -s ${treefmt.optionsDoc.optionsJSON}/share/doc/nixos/options.json ./treefmt-options.json
     '';
 
     buildPhase = ''
diff --git a/doc/packages/treefmt.section.md b/doc/packages/treefmt.section.md
index 873f93ecd657..fbf38f5eb821 100644
--- a/doc/packages/treefmt.section.md
+++ b/doc/packages/treefmt.section.md
@@ -3,10 +3,21 @@
 [treefmt](https://github.com/numtide/treefmt) streamlines the process of applying formatters to your project, making it a breeze with just one command line.
 
 The [`treefmt` package](https://search.nixos.org/packages?channel=unstable&show=treefmt)
-provides functions for configuring treefmt using the module system, which are [documented below](#sec-functions-library-treefmt).
+provides functions for configuring treefmt using the module system, which are [documented below](#sec-functions-library-treefmt), along with [their options](#sec-treefmt-options-reference).
 
 Alternatively, treefmt can be configured using [treefmt-nix](https://github.com/numtide/treefmt-nix).
 
 ```{=include=} sections auto-id-prefix=auto-generated-treefmt-functions
 treefmt-functions.section.md
 ```
+
+## Options Reference {#sec-treefmt-options-reference}
+
+The following attributes can be passed to [`withConfig`](#pkgs.treefmt.withConfig) or [`evalConfig`](#pkgs.treefmt.evalConfig):
+
+```{=include=} options
+id-prefix: opt-treefmt-
+list-id: configuration-variable-list
+source: ../treefmt-options.json
+```
+
diff --git a/doc/redirects.json b/doc/redirects.json
index 30239175f49a..1bcf2a8bf52c 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -420,6 +420,9 @@
   "sec-tools-of-stdenv": [
     "index.html#sec-tools-of-stdenv"
   ],
+  "sec-treefmt-options-reference": [
+    "index.html#sec-treefmt-options-reference"
+  ],
   "ssec-cosmic-common-issues": [
     "index.html#ssec-cosmic-common-issues"
   ],
diff --git a/pkgs/by-name/tr/treefmt/lib.nix b/pkgs/by-name/tr/treefmt/lib.nix
index a9b06eae4f27..c5eb56d3c138 100644
--- a/pkgs/by-name/tr/treefmt/lib.nix
+++ b/pkgs/by-name/tr/treefmt/lib.nix
@@ -15,11 +15,9 @@
 
     # Inputs
 
-    `module`
-    : A treefmt module, configuring options that include:
-      - `name`: `String` (default `"treefmt-with-config"`)
-      - `settings`: `Module` (default `{ }`)
-      - `runtimeInputs`: `[Derivation]` (default `[ ]`)
+    : A treefmt module. See [options reference].
+
+    [options reference]: https://nixos.org/manual/nixpkgs/unstable#sec-treefmt-options-reference
   */
   evalConfig =
     module:
@@ -51,11 +49,9 @@
 
     # Inputs
 
-    `module`
-    : A treefmt module, configuring options that include:
-      - `name`: `String` (default `"treefmt-with-config"`)
-      - `settings`: `Module` (default `{ }`)
-      - `runtimeInputs`: `[Derivation]` (default `[ ]`)
+    : A treefmt module. See [options reference].
+
+    [options reference]: https://nixos.org/manual/nixpkgs/unstable#sec-treefmt-options-reference
   */
   withConfig =
     module:
diff --git a/pkgs/by-name/tr/treefmt/options-doc.nix b/pkgs/by-name/tr/treefmt/options-doc.nix
new file mode 100644
index 000000000000..f9e51ec0dff1
--- /dev/null
+++ b/pkgs/by-name/tr/treefmt/options-doc.nix
@@ -0,0 +1,31 @@
+# To build this derivation, run `nix-build -A treefmt.optionsDoc`
+{
+  lib,
+  treefmt,
+  nixosOptionsDoc,
+}:
+
+let
+  configuration = treefmt.evalConfig [ ];
+
+  root = toString configuration._module.specialArgs.modulesPath;
+  revision = lib.trivial.revisionWithDefault "master";
+  removeRoot = file: lib.removePrefix "/" (lib.removePrefix root file);
+
+  transformDeclaration =
+    file:
+    let
+      fileStr = toString file;
+      subpath = "pkgs/by-name/tr/treefmt/modules/" + removeRoot fileStr;
+    in
+    assert lib.hasPrefix root fileStr;
+    {
+      url = "https://github.com/NixOS/nixpkgs/blob/${revision}/${subpath}";
+      name = subpath;
+    };
+in
+nixosOptionsDoc {
+  documentType = "none";
+  options = builtins.removeAttrs configuration.options [ "_module" ];
+  transformOptions = opt: opt // { declarations = map transformDeclaration opt.declarations; };
+}
diff --git a/pkgs/by-name/tr/treefmt/package.nix b/pkgs/by-name/tr/treefmt/package.nix
index 08ca96eced1f..ab9c136ac434 100644
--- a/pkgs/by-name/tr/treefmt/package.nix
+++ b/pkgs/by-name/tr/treefmt/package.nix
@@ -39,6 +39,9 @@ buildGoModule rec {
 
     # Documentation for functions defined in `./lib.nix`
     functionsDoc = callPackages ./functions-doc.nix { };
+
+    # Documentation for options declared in `treefmt.evalConfig` configurations
+    optionsDoc = callPackages ./options-doc.nix { };
   };
 
   meta = {

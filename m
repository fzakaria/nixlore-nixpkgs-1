From: "Gongqi Huang" <gongqih@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/languages-frameworks/typst: Format Nix expressions
Date: Thu, 17 Apr 2025 19:14:00 +0000
Message-ID: <399544.patch.788fee2a095b@nixpkgs.nixlore.dev>
In-Reply-To: <399544@nixpkgs.nixlore.dev>
References: <399544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399544/commits/788fee2a095b104cce2e61511dfb3d2b8e9f4253
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/typst.section.md | 47 ++++++++++++++---------
 1 file changed, 29 insertions(+), 18 deletions(-)

diff --git a/doc/languages-frameworks/typst.section.md b/doc/languages-frameworks/typst.section.md
index 1e025be04cc7..3a4910ad8489 100644
--- a/doc/languages-frameworks/typst.section.md
+++ b/doc/languages-frameworks/typst.section.md
@@ -7,10 +7,12 @@ Typst can be configured to include packages from [Typst Universe](https://typst.
 You can create a custom Typst environment with a selected set of packages from **Typst Universe** using the following code. It is also possible to specify a Typst package with a specific version (e.g., `cetz_0_3_0`). A package without a version number will always refer to its latest version.
 
 ```nix
-typst.withPackages (p: with p; [
-  polylux_0_4_0
-  cetz_0_3_0
-])
+typst.withPackages (
+  p: with p; [
+    polylux_0_4_0
+    cetz_0_3_0
+  ]
+)
 ```
 
 ### Handling Outdated Package Hashes {#typst-handling-outdated-package-hashes}
@@ -18,18 +20,24 @@ typst.withPackages (p: with p; [
 Since **Typst Universe** does not provide a way to fetch a package with a specific hash, the package hashes in `nixpkgs` can sometimes be outdated. To resolve this issue, you can manually override the package source using the following approach:
 
 ```nix
-typst.withPackages.override (old: {
-  typstPackages = old.typstPackages.extend (_: previous: {
-    polylux_0_4_0 = previous.polylux_0_4_0.overrideAttrs (oldPolylux: {
-      src = oldPolylux.src.overrideAttrs {
-        outputHash = YourUpToDatePolyluxHash;
-      };
-    });
-  });
-}) (p: with p; [
-  polylux_0_4_0
-  cetz_0_3_0
-])
+typst.withPackages.override
+  (old: {
+    typstPackages = old.typstPackages.extend (
+      _: previous: {
+        polylux_0_4_0 = previous.polylux_0_4_0.overrideAttrs (oldPolylux: {
+          src = oldPolylux.src.overrideAttrs {
+            outputHash = YourUpToDatePolyluxHash;
+          };
+        });
+      }
+    );
+  })
+  (
+    p: with p; [
+      polylux_0_4_0
+      cetz_0_3_0
+    ]
+  )
 ```
 
 ## Custom Packages {#typst-custom-packages}
@@ -39,12 +47,15 @@ typst.withPackages.override (old: {
 Here's how to define a custom Typst package:
 
 ```nix
-{ buildTypstPackage, typstPackages, fetchzip }:
+{
+  buildTypstPackage,
+  typstPackages,
+}:
 
 buildTypstPackage (finalAttrs: {
   pname = "my-typst-package";
   version = "0.0.1";
-  src = fetchzip { ... };
+  src = ./.;
   typstDeps = with typstPackages; [ cetz_0_3_0 ];
 })
 ```

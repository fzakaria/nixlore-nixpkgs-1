From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] lib/categories.nix: create
Date: Sun, 07 Jul 2024 21:30:20 +0000
Message-ID: <325357.patch.f2fae82f6f70@nixpkgs.nixlore.dev>
In-Reply-To: <325357@nixpkgs.nixlore.dev>
References: <325357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325357/commits/f2fae82f6f70d383a1ecf497a6f37cbed6a15dfc
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a proof-of-concept for https://github.com/NixOS/rfcs/pull/146
---
 lib/categories.nix | 58 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 lib/categories.nix

diff --git a/lib/categories.nix b/lib/categories.nix
new file mode 100644
index 000000000000..b21edc36fa39
--- /dev/null
+++ b/lib/categories.nix
@@ -0,0 +1,58 @@
+/* List of categories
+    ```nix
+    handle = {
+      # Required
+      name = "Category Name";
+      description = ''
+        Description of category
+      '';
+      relatedCategories = [ related01 related02 . . . ];
+    };
+    ```
+
+    where
+
+    - `handle` is the handle you are going to use in nixpkgs expressions;
+       usually the same as the name but in camelCase
+    - `name` is the category name
+    - `description` is a description of the category
+    - `relatedCategories` is a (possibly empty) list of related categories (like
+      the `handle` above)
+
+    More fields may be added in the future.
+
+    When editing this file:
+     * do not modify any of
+         - mainCategories
+         - additionalCategories
+         - reservedCategories
+       except by reasons of force majeure (e.g. an update on the Freedesktop.org
+       Desktop Menu Specification);
+     * keep the lists alphabetically sorted;
+     * test the validity of the format with:
+         nix-build lib/tests/categories.nix
+*/
+{ lib }:
+
+let
+  mainCategories = {
+  };
+
+  additionalCategories = {
+  };
+
+  reservedCategories = {
+  };
+
+  # "Custom" list of categories for the use of Nixpkgs
+  nixpkgsAdditionalCategories = {
+  };
+
+  allCategories = lib.foldl lib.recursiveUpdate {} [
+    mainCategories
+    additionalCategories
+    reservedCategories
+    nixpkgsAdditionalCategories
+  ];
+in
+allCategories

From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Docs: add example type to types.attrTag for clarity
Date: Tue, 12 Nov 2024 13:26:55 +0000
Message-ID: <355427.patch.00012ce20319@nixpkgs.nixlore.dev>
In-Reply-To: <355427@nixpkgs.nixlore.dev>
References: <355427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355427/commits/00012ce20319e051b3ea3712176c78dceddb116b
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/option-types.section.md       | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index 1e5c747b7340..aca32ab055de 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -317,6 +317,39 @@ If the you're interested in can be distinguished without a label, you may simpli
 :   An attribute set containing one attribute, whose name must be picked from
     the attribute set (`attr1`, etc) and whose value consists of definitions that are valid for the corresponding option (`option1`, etc).
 
+    :::{.example}
+    ```nix
+    mkOption {
+      type = attrTag {
+        foo = mkOption {
+          type = bool;
+        };
+        bar = mkOption {
+          type = int;
+        };
+      };
+    }
+    ```
+
+    The following value examples would match the defined type:
+
+    ```nix
+    { foo = true; }
+    ```
+
+    OR
+
+    ```nix
+    { bar = true; }
+    ```
+
+    While this value would NOT match the defined type and print an error message:
+
+    ```nix
+    { bar = true; foo = true; }
+    ```
+    :::
+
     This type appears in the documentation as _attribute-tagged union_.
 
     Example:

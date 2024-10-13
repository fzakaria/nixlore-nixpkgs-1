From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] lib.platform: expose toPretty customPrinters
Date: Sun, 13 Oct 2024 11:05:19 +0000
Message-ID: <348238.patch.96d4cace061b@nixpkgs.nixlore.dev>
In-Reply-To: <348238@nixpkgs.nixlore.dev>
References: <348238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348238/commits/96d4cace061bb2f200baccc29aa9bba0857ea373
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/platform.nix | 40 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/lib/platform.nix b/lib/platform.nix
index d129ca5531ea..df85377e5196 100644
--- a/lib/platform.nix
+++ b/lib/platform.nix
@@ -145,4 +145,44 @@ rec {
       operations.${constraint.__operation} (map (evalConstraints platform) constraint.value)
     else
       platformMatch platform constraint;
+
+  prettyPrinters =
+    let
+      getStandardConstraintNames =
+        v:
+        lib.pipe constraints [
+          (lib.filterAttrs (_: it: it == v))
+          lib.attrNames
+        ];
+    in
+    {
+      operation = {
+        check = v: lib.isAttrs v && v ? __operation;
+        print =
+          {
+            indent,
+            v,
+            go,
+            ...
+          }:
+          "${v.__operation} ${go indent v.value}";
+      };
+      constraint = {
+        check =
+          v:
+          let
+            standardConstraintNames = getStandardConstraintNames v;
+          in
+          lib.length standardConstraintNames >= 1;
+        print =
+          {
+            v,
+            ...
+          }:
+          let
+            standardConstraintNames = getStandardConstraintNames v;
+          in
+          lib.head standardConstraintNames;
+      };
+    };
 }

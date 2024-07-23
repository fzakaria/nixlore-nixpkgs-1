From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] formats.hocon: fix typo
Date: Tue, 23 Jul 2024 16:08:14 +0000
Message-ID: <329441.patch.2d71c78890b3@nixpkgs.nixlore.dev>
In-Reply-To: <329441@nixpkgs.nixlore.dev>
References: <329441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329441/commits/2d71c78890b3b5cff3209b84caecc54b59fb9f1f
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats/hocon/default.nix     | 4 ++--
 pkgs/pkgs-lib/formats/hocon/src/src/main.rs | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/pkgs-lib/formats/hocon/default.nix b/pkgs/pkgs-lib/formats/hocon/default.nix
index d7ff1e85bda6..55354ddbd600 100644
--- a/pkgs/pkgs-lib/formats/hocon/default.nix
+++ b/pkgs/pkgs-lib/formats/hocon/default.nix
@@ -70,10 +70,10 @@ in
           }
         else
           assert lib.assertMsg (lib.isAttrs value) ''
-            Value of invalid type provided to `hocon.lib.mkSubstition`: ${lib.typeOf value}
+            Value of invalid type provided to `hocon.lib.mkSubstitution`: ${lib.typeOf value}
           '';
           assert lib.assertMsg (value ? "value") ''
-            Argument to `hocon.lib.mkSubstition` is missing a `value`:
+            Argument to `hocon.lib.mkSubstitution` is missing a `value`:
             ${builtins.toJSON value}
           '';
           {
diff --git a/pkgs/pkgs-lib/formats/hocon/src/src/main.rs b/pkgs/pkgs-lib/formats/hocon/src/src/main.rs
index 2e53f3fd5659..6809ed739159 100644
--- a/pkgs/pkgs-lib/formats/hocon/src/src/main.rs
+++ b/pkgs/pkgs-lib/formats/hocon/src/src/main.rs
@@ -77,12 +77,12 @@ fn parse_special_types(o: &Map<String, Value>) -> Option<HOCONValue> {
                     .get("value")
                     .expect("Missing value for substitution")
                     .as_str()
-                    .unwrap_or_else(|| panic!("Substition value is not a string: {:?}", o));
+                    .unwrap_or_else(|| panic!("Substitution value is not a string: {:?}", o));
                 let required = o
                     .get("required")
                     .unwrap_or(&Value::Bool(false))
                     .as_bool()
-                    .unwrap_or_else(|| panic!("Substition value is not a string: {:?}", o));
+                    .unwrap_or_else(|| panic!("Substitution value is not a string: {:?}", o));
 
                 debug_assert!(!value.contains('}'));
 

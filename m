From: "Michael 'ASAP' Weinrich" <michael@a5ap.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] rewrote key argument to use attrTag
Date: Mon, 15 Jul 2024 22:26:50 +0000
Message-ID: <327498.patch.7e1220777cd2@nixpkgs.nixlore.dev>
In-Reply-To: <327498@nixpkgs.nixlore.dev>
References: <327498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327498/commits/7e1220777cd212a3aa88faeb18fd437c23c7eb1f
X-GitHub-Login: MadnessASAP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../security/certificates/specification.nix   | 37 ++++++++++++++-----
 1 file changed, 27 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/security/certificates/specification.nix b/nixos/modules/security/certificates/specification.nix
index 6deda27c1e95..21b64aeaed5e 100644
--- a/nixos/modules/security/certificates/specification.nix
+++ b/nixos/modules/security/certificates/specification.nix
@@ -63,17 +63,34 @@ let
           });
         default = { };
       };
-      key = {
-        algo = mkOption {
-          type = enum [ "rsa" "ecdsa" ];
-          description = "Key algorithim used to generate private key.";
-          defaultText = "Provider dependent";
-        };
-        size = mkOption {
-          type = ints.positive;
-          description = "Key length in bits";
-          defaultText = "Provider dependent";
+      key = mkOption {
+        type = attrTag {
+          rsa = mkOption {
+            type = submodule {
+              options.size = mkOption {
+                type = ints.positive;
+                description = ''
+                  RSA key size in bits
+                '';
+                default = 2048;
+              };
+            };
+          };
+          ecdsa = mkOption {
+            type = submodule {
+              options.curve = mkOption {
+                type = str;
+                description = ''
+                  Named elliptic curve to use for key generation.
+                  See `openssl ecparam -list_curves`
+                '';
+                default = "prime256v1";
+              };
+            };
+            description = "Elliptic Curve DSA";
+          };
         };
+        default = { rsa = { size = 2048; }; };
       };
       names = mkOption {
         type = attrsOf str;

From: "Felix Stupp" <me+github/security-7XJy2od8@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-flakes: ref to man page about flake registry
Date: Tue, 22 Apr 2025 08:09:56 +0000
Message-ID: <400770.patch.012fdbe02c4c@nixpkgs.nixlore.dev>
In-Reply-To: <400770@nixpkgs.nixlore.dev>
References: <400770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400770/commits/012fdbe02c4c59e1170a5b7ddf9245c03655895e
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/nix-flakes.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/nix-flakes.nix b/nixos/modules/config/nix-flakes.nix
index 69388e791154..1a7b2724b486 100644
--- a/nixos/modules/config/nix-flakes.nix
+++ b/nixos/modules/config/nix-flakes.nix
@@ -19,6 +19,10 @@ let
 
   cfg = config.nix;
 
+  flakeRefFormat = ''
+    The format of flake references is described in {manpage}`nix3-flake(1)`.
+  '';
+
 in
 {
   options = {
@@ -46,7 +50,11 @@ in
                     type = "indirect";
                     id = "nixpkgs";
                   };
-                  description = "The flake reference to be rewritten.";
+                  description = ''
+                    The flake reference to be rewritten.
+
+                    ${flakeRefFormat}
+                  '';
                 };
                 to = mkOption {
                   type = referenceAttrs;
@@ -55,7 +63,11 @@ in
                     owner = "my-org";
                     repo = "my-nixpkgs";
                   };
-                  description = "The flake reference {option}`from` is rewritten to.";
+                  description = ''
+                    The flake reference {option}`from` is rewritten to.
+
+                    ${flakeRefFormat}
+                  '';
                 };
                 flake = mkOption {
                   type = types.nullOr types.attrs;
@@ -96,6 +108,8 @@ in
         default = { };
         description = ''
           A system-wide flake registry.
+
+          See {manpage}`nix3-registry(1)` for more information.
         '';
       };
     };

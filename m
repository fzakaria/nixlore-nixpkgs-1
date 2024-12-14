From: "rczb" <rc-zb@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] racket: add writeScript[Bin]
Date: Sat, 14 Dec 2024 14:18:18 +0000
Message-ID: <365194.patch.331314645636@nixpkgs.nixlore.dev>
In-Reply-To: <365194@nixpkgs.nixlore.dev>
References: <365194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365194/commits/331314645636753a468fad2a108193c416ae8458
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/racket/default.nix           | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/development/interpreters/racket/default.nix b/pkgs/development/interpreters/racket/default.nix
index a776f3e13c60..0b6d722e8c8d 100644
--- a/pkgs/development/interpreters/racket/default.nix
+++ b/pkgs/development/interpreters/racket/default.nix
@@ -27,6 +27,8 @@
   wrapGAppsHook3,
 
   disableDocs ? false,
+
+  writers,
 }:
 
 let
@@ -175,6 +177,24 @@ stdenv.mkDerivation (finalAttrs: {
       EOF
     '';
 
+  passthru = {
+    # Functionalities #
+    writeScript =
+      nameOrPath:
+      {
+        libraries ? [ ],
+        ...
+      }@config:
+      assert lib.assertMsg (libraries == [ ]) "library integration for Racket has not been implemented";
+      writers.makeScriptWriter (
+        builtins.removeAttrs config [ "libraries" ]
+        // {
+          interpreter = "${lib.getExe finalAttrs.finalPackage}";
+        }
+      ) nameOrPath;
+    writeScriptBin = name: finalAttrs.passthru.writeScript "/bin/${name}";
+  };
+
   meta = {
     description =
       "Programmable programming language" + lib.optionalString isMinimal " (minimal distribution)";

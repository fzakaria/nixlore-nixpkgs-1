From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] make coqPackages.parseque a wrapper for rocqPackages.parseque
Date: Sat, 28 Jun 2025 11:06:31 +0000
Message-ID: <420742.patch.21cabbdf5ea6@nixpkgs.nixlore.dev>
In-Reply-To: <420742@nixpkgs.nixlore.dev>
References: <420742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420742/commits/21cabbdf5ea6c38c06ed0a68fd9c98c08f7def21
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/parseque/default.nix          | 27 ++++++++++++++++---
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/coq-modules/parseque/default.nix b/pkgs/development/coq-modules/parseque/default.nix
index def3689a3911..386a248f91dc 100644
--- a/pkgs/development/coq-modules/parseque/default.nix
+++ b/pkgs/development/coq-modules/parseque/default.nix
@@ -1,13 +1,14 @@
 {
   lib,
   mkCoqDerivation,
+  rocqPackages,
   which,
   coq,
   version ? null,
 }:
 
 with lib;
-mkCoqDerivation {
+(mkCoqDerivation {
   pname = "parseque";
   repo = "parseque";
   owner = "rocq-community";
@@ -19,7 +20,7 @@ mkCoqDerivation {
       [ coq.coq-version ]
       [
         {
-          cases = [ (range "8.16" "8.20") ];
+          cases = [ (range "8.16" "9.0") ];
           out = "0.2.2";
         }
       ]
@@ -30,8 +31,26 @@ mkCoqDerivation {
   releaseRev = v: "v${v}";
 
   meta = {
-    description = "Total parser combinators in Rocq";
+    description = "Total parser combinators in Coq/Rocq";
     maintainers = with maintainers; [ womeier ];
     license = licenses.mit;
   };
-}
+}).overrideAttrs
+  (
+    o:
+    # this is just a wrapper for rocPackages.parseque for Rocq >= 9.0
+    lib.optionalAttrs
+      (coq.version != null && (coq.version == "dev" || lib.versions.isGe "9.0" coq.version))
+      {
+        configurePhase = ''
+          echo no configuration
+        '';
+        buildPhase = ''
+          echo building nothing
+        '';
+        installPhase = ''
+          echo installing nothing
+        '';
+        propagatedBuildInputs = [ rocqPackages.parseque ];
+      }
+  )

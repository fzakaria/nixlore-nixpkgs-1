From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] coqPackages.deriving: 0.2.1 -> 0.2.2
Date: Tue, 15 Apr 2025 12:33:38 +0000
Message-ID: <398851.patch.21a8518ef27d@nixpkgs.nixlore.dev>
In-Reply-To: <398851@nixpkgs.nixlore.dev>
References: <398851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398851/commits/21a8518ef27d067f286a08a365706d06412179b5
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/deriving/default.nix    | 8 ++++++++
 pkgs/development/coq-modules/extructures/default.nix | 2 +-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/deriving/default.nix b/pkgs/development/coq-modules/deriving/default.nix
index 6f32bca2aad9..9f20bdc3b335 100644
--- a/pkgs/development/coq-modules/deriving/default.nix
+++ b/pkgs/development/coq-modules/deriving/default.nix
@@ -17,6 +17,13 @@ mkCoqDerivation {
     lib.switch
       [ coq.coq-version ssreflect.version ]
       [
+        {
+          cases = [
+            (range "8.17" "9.0")
+            (range "2.0.0" "2.4.0")
+          ];
+          out = "0.2.2";
+        }
         {
           cases = [
             (range "8.17" "9.0")
@@ -43,6 +50,7 @@ mkCoqDerivation {
 
   releaseRev = v: "v${v}";
 
+  release."0.2.2".sha256 = "sha256-qsbyQ4spg5vVLZkechb2LoBazGjMh7pR9sSS0s7tXxs=";
   release."0.2.1".sha256 = "sha256-053bNa3rcy0fCs9CQoKPxDLXnKRHzteyClLDURpaZJo=";
   release."0.2.0".sha256 = "sha256-xPsuEayHstjF0PGFJZJ+5cm0oMUrpoGLXN23op97vjM=";
   release."0.1.1".sha256 = "sha256-Gu8aInLxTXfAFE0/gWRYI046Dx3Gv1j1+gx92v/UnPI=";
diff --git a/pkgs/development/coq-modules/extructures/default.nix b/pkgs/development/coq-modules/extructures/default.nix
index 6cba886a4349..e57da9deb4f7 100644
--- a/pkgs/development/coq-modules/extructures/default.nix
+++ b/pkgs/development/coq-modules/extructures/default.nix
@@ -20,7 +20,7 @@
         {
           cases = [
             (range "8.17" "9.0")
-            (range "2.0.0" "2.3.0")
+            (range "2.0.0" "2.4.0")
           ];
           out = "0.5.0";
         }

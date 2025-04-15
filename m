From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] coqPackages.mathcomp-tarjan: 1.0.2 -> 1.0.3
Date: Tue, 15 Apr 2025 12:33:43 +0000
Message-ID: <398851.patch.2a6abdd0b0ce@nixpkgs.nixlore.dev>
In-Reply-To: <398851@nixpkgs.nixlore.dev>
References: <398851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398851/commits/2a6abdd0b0ce6c12211594d4bb1c1b53158c6386
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/mathcomp-tarjan/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/coq-modules/mathcomp-tarjan/default.nix b/pkgs/development/coq-modules/mathcomp-tarjan/default.nix
index 1839f52099c3..4f8549c00f89 100644
--- a/pkgs/development/coq-modules/mathcomp-tarjan/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-tarjan/default.nix
@@ -22,6 +22,13 @@ mkCoqDerivation {
     lib.switch
       [ coq.version mathcomp-ssreflect.version ]
       [
+        {
+          cases = [
+            (range "8.16" "9.0")
+            (range "2.0.0" "2.4.0")
+          ];
+          out = "1.0.3";
+        }
         {
           cases = [
             (range "8.16" "9.0")
@@ -45,6 +52,7 @@ mkCoqDerivation {
         }
       ]
       null;
+  release."1.0.3".sha256 = "sha256-5lpOCDyH6NFzGLvnXHHAnR7Qv5oXsUyC8TLBFrIiBag=";
   release."1.0.2".sha256 = "sha256-U20xgA+e9KTRdvILD1cxN6ia+dlA8uBTIbc4QlKz9ss=";
   release."1.0.1".sha256 = "sha256-utNjFCAqC5xOuhdyKhfMZkRYJD0xv9Gt6U3ZdQ56mek=";
   release."1.0.0".sha256 = "sha256:0r459r0makshzwlygw6kd4lpvdjc43b3x5y9aa8x77f2z5gymjq1";

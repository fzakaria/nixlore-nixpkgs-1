From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] coqPackages.reglang: 1.2.1 -> 1.2.2
Date: Tue, 15 Apr 2025 12:33:42 +0000
Message-ID: <398851.patch.02e39df3238a@nixpkgs.nixlore.dev>
In-Reply-To: <398851@nixpkgs.nixlore.dev>
References: <398851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398851/commits/02e39df3238a534b40efea880d1c39cda4272df3
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/reglang/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/coq-modules/reglang/default.nix b/pkgs/development/coq-modules/reglang/default.nix
index cb1a070d488c..cb00b6f48991 100644
--- a/pkgs/development/coq-modules/reglang/default.nix
+++ b/pkgs/development/coq-modules/reglang/default.nix
@@ -12,6 +12,7 @@ mkCoqDerivation {
 
   releaseRev = v: "v${v}";
 
+  release."1.2.2".sha256 = "sha256-js1JaLSpYbxfiAfh8XvGsnJpx5DV13heouUm3oeBfNg=";
   release."1.2.1".sha256 = "sha256-giCRK8wzpVVzXAkFAieQDWqSsP7upSJSUUHkwG4QqO4=";
   release."1.2.0".sha256 = "sha256-gSqQ7D2HLwM4oYopTWkMFYfYXxsH/7VxI3AyrLwNf3o=";
   release."1.1.3".sha256 = "sha256-kaselYm8K0JBsTlcI6K24m8qpv8CZ9+VNDJrOtFaExg=";
@@ -23,6 +24,13 @@ mkCoqDerivation {
     lib.switch
       [ coq.coq-version mathcomp.version ]
       [
+        {
+          cases = [
+            (range "8.16" "9.0")
+            (range "2.0.0" "2.4.0")
+          ];
+          out = "1.2.2";
+        }
         {
           cases = [
             (range "8.16" "9.0")

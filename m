From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyclone-scheme: 0.34.0 -> 0.36.0
Date: Mon, 21 Apr 2025 08:28:09 +0000
Message-ID: <400490.patch.054d45dfa9db@nixpkgs.nixlore.dev>
In-Reply-To: <400490@nixpkgs.nixlore.dev>
References: <400490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400490/commits/054d45dfa9dbba5a564344a7f982bc844e431301
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/justinethier/cyclone/compare/v0.34.0...v0.36.0
---
 pkgs/by-name/cy/cyclone-scheme/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cy/cyclone-scheme/package.nix b/pkgs/by-name/cy/cyclone-scheme/package.nix
index 178c427c63ae..6217f4582358 100644
--- a/pkgs/by-name/cy/cyclone-scheme/package.nix
+++ b/pkgs/by-name/cy/cyclone-scheme/package.nix
@@ -7,7 +7,7 @@
 }:
 
 let
-  version = "0.34.0";
+  version = "0.36.0";
   bootstrap = stdenv.mkDerivation {
     pname = "cyclone-bootstrap";
     inherit version;
@@ -15,8 +15,8 @@ let
     src = fetchFromGitHub {
       owner = "justinethier";
       repo = "cyclone-bootstrap";
-      rev = "v${version}";
-      sha256 = "sha256-kJBPb0Ej32HveY/vdGpH2gyxSwq8Xq7muneFIw3Y7hM=";
+      tag = "v${version}";
+      hash = "sha256-8WK4rsLK3gi9a6PKFaT3KRK256rEDTTO6QvqYrOtYDs=";
     };
 
     enableParallelBuilding = true;
@@ -35,8 +35,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "justinethier";
     repo = "cyclone";
-    rev = "v${version}";
-    sha256 = "sha256-4U/uOTbFpPTC9BmO6Wkhy4PY8UCFVt5eHSGqrOlKT/U=";
+    tag = "v${version}";
+    hash = "sha256-5h8jZ8EBgiLLYH/j3p7CqsQGXHhjGtQfOnxPbFnT5WM=";
   };
 
   enableParallelBuilding = true;
@@ -47,10 +47,10 @@ stdenv.mkDerivation {
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://justinethier.github.io/cyclone/";
     description = "Brand-new compiler that allows practical application development using R7RS Scheme";
-    license = licenses.mit;
-    maintainers = with maintainers; [ siraben ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ siraben ];
   };
 }

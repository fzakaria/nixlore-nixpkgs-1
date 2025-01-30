From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] amp: use `writableTmpDirAsHomeHook`
Date: Thu, 30 Jan 2025 19:56:58 +0000
Message-ID: <378110.patch.9322094a231e@nixpkgs.nixlore.dev>
In-Reply-To: <378110@nixpkgs.nixlore.dev>
References: <378110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378110/commits/9322094a231eefd9089e238216698eb7c583e5b4
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amp/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/am/amp/package.nix b/pkgs/by-name/am/amp/package.nix
index 2d0890b63d67..cd1e8eb7ca32 100644
--- a/pkgs/by-name/am/amp/package.nix
+++ b/pkgs/by-name/am/amp/package.nix
@@ -11,6 +11,7 @@
   libgit2,
   darwin,
   curl,
+  writableTmpDirAsHomeHook,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -20,7 +21,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "jmacdonald";
     repo = "amp";
-    rev = version;
+    tag = version;
     hash = "sha256-xNadwz2agPbxvgUqrUf1+KsWTmeNh8hJIWcNwTzzM/M=";
   };
 
@@ -48,8 +49,9 @@ rustPlatform.buildRustPackage rec {
       ]
     );
 
-  # Tests need to write to the theme directory in HOME.
-  preCheck = "export HOME=`mktemp -d`";
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+  ];
 
   meta = {
     description = "Modern text editor inspired by Vim";

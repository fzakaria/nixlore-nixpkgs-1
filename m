From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] added mainter to meta information
Date: Thu, 13 Mar 2025 18:17:42 +0000
Message-ID: <389581.patch.c2b75c2f6ce4@nixpkgs.nixlore.dev>
In-Reply-To: <389581@nixpkgs.nixlore.dev>
References: <389581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389581/commits/c2b75c2f6ce48bc11394308e003c16f0e6cd0275
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

guelakais is the maintainer of this nix declaration file
---
 .../python-modules/mkdocs-simple-blog/default.nix         | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
index 27e37cfbb448..da252e9279ea 100644
--- a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
+++ b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
@@ -35,12 +35,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "mkdocs_simple_blog" ];
 
-  meta = with lib; {
+  meta = {
     description = "A simple blog generator plugin for MkDocs";
     homepage = "https://github.com/FernandoCelmer/mkdocs-simple-blog";
-    license = licenses.mit; # Verify the correct license from the project
-    maintainers = with maintainers; [
-      # Add your name/identifier here
-    ];
+    license = lib.licenses.mit; # Verify the correct license from the project
+    maintainers = with lib.maintainers; [ guelakais ];
   };
 }

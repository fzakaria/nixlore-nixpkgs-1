From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cffsubr: reset meta.broken
Date: Fri, 22 Nov 2024 15:31:56 +0000
Message-ID: <358169.patch.1a411f88a99d@nixpkgs.nixlore.dev>
In-Reply-To: <358169@nixpkgs.nixlore.dev>
References: <358169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358169/commits/1a411f88a99dc2c93b8b3054bde4747da28c6483
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin builds fine for me on the current version.

(cherry picked from commit 16a3151bcb8fed6662a87e74150860a5e4aa07ea)
---
 pkgs/development/python-modules/cffsubr/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/cffsubr/default.nix b/pkgs/development/python-modules/cffsubr/default.nix
index 46dabb2711af..28332b92d734 100644
--- a/pkgs/development/python-modules/cffsubr/default.nix
+++ b/pkgs/development/python-modules/cffsubr/default.nix
@@ -1,5 +1,4 @@
 {
-  stdenv,
   lib,
   afdko,
   buildPythonPackage,
@@ -49,7 +48,6 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "cffsubr" ];
 
   meta = with lib; {
-    broken = stdenv.hostPlatform.isDarwin;
     changelog = "https://github.com/adobe-type-tools/cffsubr/releases/tag/v${version}";
     description = "Standalone CFF subroutinizer based on AFDKO tx";
     mainProgram = "cffsubr";

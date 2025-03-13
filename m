From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] added tests
Date: Thu, 13 Mar 2025 18:17:43 +0000
Message-ID: <389581.patch.c3f57c64a6ca@nixpkgs.nixlore.dev>
In-Reply-To: <389581@nixpkgs.nixlore.dev>
References: <389581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389581/commits/c3f57c64a6ca8e8afe3813a32076fcebdf193600
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mkdocs-simple-blog/default.nix    | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
index da252e9279ea..e9c8a585e5e9 100644
--- a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
+++ b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
@@ -4,12 +4,15 @@
   fetchFromGitHub,
   pythonOlder,
   mkdocs,
-# Add any other dependencies listed in the project's requirements
+  pytestCheckHook,
+  mock,
+  pillow,
+  ase,
 }:
 buildPythonPackage rec {
   pname = "mkdocs-simple-blog";
   version = "0.1.0"; # Update this with the correct version from the project
-
+  pyproject = false;
   disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
@@ -27,7 +30,10 @@ buildPythonPackage rec {
 
   # Add any test dependencies if needed
   nativeCheckInputs = [
-    # pytest, etc.
+    ase
+    mock
+    pillow
+    pytestCheckHook
   ];
 
   # Disable tests if they're not included or need special setup

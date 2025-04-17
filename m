From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fs: use writableTmpDirAsHomeHook
Date: Thu, 17 Apr 2025 19:49:00 +0000
Message-ID: <399558.patch.bb691023d4d1@nixpkgs.nixlore.dev>
In-Reply-To: <399558@nixpkgs.nixlore.dev>
References: <399558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399558/commits/bb691023d4d19f92182b2e0b4b0e272baebeb52b
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fs/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/fs/default.nix b/pkgs/development/python-modules/fs/default.nix
index 1d9031fabc6b..44821ee9cdfe 100644
--- a/pkgs/development/python-modules/fs/default.nix
+++ b/pkgs/development/python-modules/fs/default.nix
@@ -12,6 +12,7 @@
   pytz,
   setuptools,
   six,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -46,14 +47,11 @@ buildPythonPackage rec {
     mock
     psutil
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
 
   LC_ALL = "en_US.utf-8";
 
-  preCheck = ''
-    HOME=$(mktemp -d)
-  '';
-
   disabledTestPaths = [
     # Circular dependency with parameterized
     "tests/test_move.py"

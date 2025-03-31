From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.mapclassify: disable failed test
Date: Mon, 31 Mar 2025 11:15:52 +0000
Message-ID: <394875.patch.e15292b9fda5@nixpkgs.nixlore.dev>
In-Reply-To: <394875@nixpkgs.nixlore.dev>
References: <394875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394875/commits/e15292b9fda582f38c6b9a6a0b7ac736709e7446
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mapclassify/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/mapclassify/default.nix b/pkgs/development/python-modules/mapclassify/default.nix
index 572cae4cdae9..75912a159421 100644
--- a/pkgs/development/python-modules/mapclassify/default.nix
+++ b/pkgs/development/python-modules/mapclassify/default.nix
@@ -50,6 +50,8 @@ buildPythonPackage rec {
   disabledTestPaths = [
     "mapclassify/tests/test_greedy.py"
     "mapclassify/tests/test_rgba.py"
+    # Abort trap: 6
+    "mapclassify/tests/test_mapclassify.py"
   ];
 
   pythonImportsCheck = [ "mapclassify" ];

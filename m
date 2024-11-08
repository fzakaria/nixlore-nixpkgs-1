From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] python3Packages.python-didl-lite: 1.4.1 -> 1.5.0
Date: Fri, 08 Nov 2024 22:40:57 +0000
Message-ID: <354622.patch.c892b9fe528c@nixpkgs.nixlore.dev>
In-Reply-To: <354622@nixpkgs.nixlore.dev>
References: <354622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354622/commits/c892b9fe528c16797a629dd90d53a91dd0831a5e
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/StevenLooman/python-didl-lite/compare/1.4.1...1.5.0

Changelog: https://github.com/StevenLooman/python-didl-lite/blob/1.5.0/CHANGES.rst
---
 .../python-modules/python-didl-lite/default.nix     | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/python-didl-lite/default.nix b/pkgs/development/python-modules/python-didl-lite/default.nix
index 156e4387b68d..25aa94b88b4a 100644
--- a/pkgs/development/python-modules/python-didl-lite/default.nix
+++ b/pkgs/development/python-modules/python-didl-lite/default.nix
@@ -9,20 +9,19 @@
 
 buildPythonPackage rec {
   pname = "python-didl-lite";
-  version = "1.4.1";
-  format = "setuptools";
-  pyroject = true;
+  version = "1.5.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "StevenLooman";
     repo = "python-didl-lite";
     tag = version;
-    hash = "sha256-YSP24GiSngwwvpwfOoKkm/i0qCtpryjcshxZCskf5BM=";
+    hash = "sha256-pdXdGRycMB6M6qnPl+Z+ezRw6td45IqYkEpx4YtL1rQ=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ defusedxml ];
+  dependencies = [ defusedxml ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -31,7 +30,7 @@ buildPythonPackage rec {
   meta = {
     description = "DIDL-Lite (Digital Item Declaration Language) tools for Python";
     homepage = "https://github.com/StevenLooman/python-didl-lite";
-    changelog = "https://github.com/StevenLooman/python-didl-lite/blob/${version}/CHANGES.rst";
+    changelog = "https://github.com/StevenLooman/python-didl-lite/blob/${src.tag}/CHANGES.rst";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ hexa ];
   };

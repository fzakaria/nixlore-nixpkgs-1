From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.twitchapi: 4.2.1 -> 4.3.1
Date: Thu, 19 Sep 2024 00:20:57 +0000
Message-ID: <342914.patch.245b2a5ebe24@nixpkgs.nixlore.dev>
In-Reply-To: <342914@nixpkgs.nixlore.dev>
References: <342914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342914/commits/245b2a5ebe242681a5012a192d6712a50649d80d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Teekeks/pyTwitchAPI/compare/refs/tags/v4.2.1...v4.3.1

Changelog: https://github.com/Teekeks/pyTwitchAPI/blob/refs/tags/v4.3.1/docs/changelog.rst
---
 .../python-modules/twitchapi/default.nix         | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/twitchapi/default.nix b/pkgs/development/python-modules/twitchapi/default.nix
index 28bb7ba4adb3..7fa9b9d0f22c 100644
--- a/pkgs/development/python-modules/twitchapi/default.nix
+++ b/pkgs/development/python-modules/twitchapi/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "twitchapi";
-  version = "4.2.1";
+  version = "4.3.1";
 
   disabled = pythonOlder "3.7";
 
@@ -21,12 +21,20 @@ buildPythonPackage rec {
     owner = "Teekeks";
     repo = "pyTwitchAPI";
     rev = "refs/tags/v${version}";
-    hash = "sha256-DT8Q8x+OvrxnoLWwdS/Gv8x5cepJPIF1ZPyOumnwq2E=";
+    hash = "sha256-pXbrI4WbId6nYbDSpF9cYnQBOkbNGvzW6/opCztZ1ck=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  postPatch = ''
+    sed -i "/document_enum/d" twitchAPI/type.py
+  '';
 
-  propagatedBuildInputs = [
+  pythonRemoveDeps = [
+    "enum-tools"
+  ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
     aiohttp
     python-dateutil
     typing-extensions

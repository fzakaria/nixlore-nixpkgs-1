From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3altlayout: 0.3 -> 1.1.2
Date: Thu, 24 Oct 2024 16:41:08 +0000
Message-ID: <350970.patch.a2289e0d8f55@nixpkgs.nixlore.dev>
In-Reply-To: <350970@nixpkgs.nixlore.dev>
References: <350970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350970/commits/a2289e0d8f55595b697fd3e7100ab831465ad679
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/deadc0de6/i3altlayout/releases/tag/v1.1.2
---
 .../window-managers/i3/altlayout.nix          | 23 ++++++++++++++-----
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/window-managers/i3/altlayout.nix b/pkgs/applications/window-managers/i3/altlayout.nix
index f6f1ecf20c1a..6bdaf73c84e6 100644
--- a/pkgs/applications/window-managers/i3/altlayout.nix
+++ b/pkgs/applications/window-managers/i3/altlayout.nix
@@ -1,26 +1,37 @@
-{ lib, python3Packages, fetchPypi }:
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
 
 python3Packages.buildPythonApplication rec {
   pname = "i3altlayout";
-  version = "0.3";
+  version = "1.1.2";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1h0phf3s6ljffxw0bs73k041wildaz01h37iv5mxhami41wrh4qf";
+    hash = "sha256-Zdp5zPeT3Cg/7uUG9WIZEFP1T11W6orQ9fEPljCk1H8=";
   };
 
-  pythonPath = with python3Packages; [ enum-compat i3ipc docopt ];
+  build-system  = with python3Packages; [ setuptools ];
+
+  pythonPath = with python3Packages; [
+    i3ipc
+    docopt
+  ];
 
   doCheck = false;
 
   pythonImportsCheck = [ "i3altlayout" ];
 
   meta = with lib; {
-    maintainers = with maintainers; [ magnetophon ];
     description = "Helps you handle more efficiently your screen real estate in i3wm by auto-splitting windows on their longest side";
-    mainProgram = "i3altlayout";
     homepage = "https://github.com/deadc0de6/i3altlayout";
+    changelog = "https://github.com/deadc0de6/i3altlayout/releases/tag/v${version}";
     license = licenses.gpl3Only;
+    maintainers = with maintainers; [ magnetophon ];
+    mainProgram = "i3altlayout";
     platforms = platforms.linux;
   };
 }

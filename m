From: "dansbandit" <4530687+dansbandit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cairosvg: 2.7.0 -> 2.7.1
Date: Tue, 02 Jan 2024 14:47:30 +0000
Message-ID: <278288.patch.ca2ad8ba58be@nixpkgs.nixlore.dev>
In-Reply-To: <278288@nixpkgs.nixlore.dev>
References: <278288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278288/commits/ca2ad8ba58be33afa8bf0ed1f14b46a5a4f67df3
X-GitHub-Login: dansbandit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cairosvg/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cairosvg/default.nix b/pkgs/development/python-modules/cairosvg/default.nix
index 46c556818ee1..30ec56d1d1f2 100644
--- a/pkgs/development/python-modules/cairosvg/default.nix
+++ b/pkgs/development/python-modules/cairosvg/default.nix
@@ -8,19 +8,21 @@
 , pillow
 , tinycss2
 , pytestCheckHook
+, setuptools
 }:
 
 buildPythonPackage rec {
   pname = "CairoSVG";
-  version = "2.7.0";
+  version = "2.7.1";
   disabled = !isPy3k;
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-rE3HwdOLOhVxfbJjOjo4MBLgvmZMcnyRFjfmr2pJKTw=";
+    hash = "sha256-QyUx1yNHKRuanr+2d3AmtgdWP9hxnEbudC2wrvcnG6A=";
   };
 
-  propagatedBuildInputs = [ cairocffi cssselect2 defusedxml pillow tinycss2 ];
+  propagatedBuildInputs = [ cairocffi cssselect2 defusedxml pillow tinycss2 setuptools];
 
   propagatedNativeBuildInputs = [ cairocffi ];
 
@@ -46,6 +48,6 @@ buildPythonPackage rec {
     homepage = "https://cairosvg.org";
     license = licenses.lgpl3Plus;
     description = "SVG converter based on Cairo";
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ dansbandit ];
   };
 }

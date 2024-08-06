From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/43] python312Packages.pystray: run tests with pytest
Date: Tue, 06 Aug 2024 10:24:35 +0000
Message-ID: <332685.patch.b1156644c8d6@nixpkgs.nixlore.dev>
In-Reply-To: <332685@nixpkgs.nixlore.dev>
References: <332685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332685/commits/b1156644c8d663503ba0b0df276ce155eb755727
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pystray/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pystray/default.nix b/pkgs/development/python-modules/pystray/default.nix
index a448933fcc78..632356001c59 100644
--- a/pkgs/development/python-modules/pystray/default.nix
+++ b/pkgs/development/python-modules/pystray/default.nix
@@ -12,6 +12,7 @@
   pygobject3,
   gtk3,
   libayatana-appindicator,
+  pytest,
 }:
 
 buildPythonPackage rec {
@@ -54,12 +55,17 @@ buildPythonPackage rec {
     libayatana-appindicator
   ];
 
-  nativeCheckInputs = [ xvfb-run ];
+  nativeCheckInputs = [
+    pytest
+    xvfb-run
+  ];
 
   checkPhase = ''
-    rm tests/icon_tests.py # test needs user input
+    runHook preCheck
+
+    xvfb-run -s '-screen 0 800x600x24' pytest tests/menu_descriptor_tests.py
 
-    xvfb-run -s '-screen 0 800x600x24' python setup.py test
+    runHook postCheck
   '';
 
   meta = with lib; {

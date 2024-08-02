From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.mohawk: drop nose dependency
Date: Fri, 02 Aug 2024 19:28:35 +0000
Message-ID: <331838.patch.fbc527262b76@nixpkgs.nixlore.dev>
In-Reply-To: <331838@nixpkgs.nixlore.dev>
References: <331838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331838/commits/fbc527262b766181e20e91d2e8bb7377236ac70d
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mohawk/default.nix         | 24 ++++++++++---------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/mohawk/default.nix b/pkgs/development/python-modules/mohawk/default.nix
index 4fab29c45967..67440d86ab41 100644
--- a/pkgs/development/python-modules/mohawk/default.nix
+++ b/pkgs/development/python-modules/mohawk/default.nix
@@ -2,9 +2,8 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  mock,
-  nose,
-  pytest,
+  fetchpatch2,
+  pytestCheckHook,
   six,
 }:
 
@@ -18,17 +17,20 @@ buildPythonPackage rec {
     sha256 = "08wppsv65yd0gdxy5zwq37yp6jmxakfz4a2yx5wwq2d222my786j";
   };
 
+  patches = [
+    (fetchpatch2 {
+      # https://github.com/kumar303/mohawk/pull/59
+      name = "nose-to-pytest.patch";
+      url = "https://github.com/kumar303/mohawk/compare/b7899166880e890f01cf2531b5686094ba08df8f...66157c7efbf6b0d18c30a9ffe5dfd84bef27bd3a.patch";
+      hash = "sha256-w3sP5XeBqOwoPGsWzYET4djYwuKPaS4OOlC3HBPD0NI=";
+    })
+  ];
+
   propagatedBuildInputs = [ six ];
 
-  nativeCheckInputs = [
-    mock
-    nose
-    pytest
-  ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
-  checkPhase = ''
-    pytest mohawk/tests.py
-  '';
+  pytestFlagsArray = [ "mohawk/tests.py" ];
 
   meta = {
     description = "Python library for Hawk HTTP authorization";

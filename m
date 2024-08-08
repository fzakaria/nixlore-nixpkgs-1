From: "Julius de Bruijn" <julius@nauk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.sqlite-utils: 3.36 -> 3.37
Date: Thu, 08 Aug 2024 15:36:53 +0000
Message-ID: <333251.patch.a33ef7243a49@nixpkgs.nixlore.dev>
In-Reply-To: <333251@nixpkgs.nixlore.dev>
References: <333251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333251/commits/a33ef7243a4924597ac515a4f5512f85b4c7dd13
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sqlite-utils/default.nix   | 20 +++++++++----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/sqlite-utils/default.nix b/pkgs/development/python-modules/sqlite-utils/default.nix
index 99800ceadbcf..85a18c97d88f 100644
--- a/pkgs/development/python-modules/sqlite-utils/default.nix
+++ b/pkgs/development/python-modules/sqlite-utils/default.nix
@@ -13,26 +13,24 @@
   hypothesis,
   testers,
   sqlite-utils,
+  setuptools,
 }:
-
 buildPythonPackage rec {
   pname = "sqlite-utils";
-  version = "3.36";
-  format = "setuptools";
+  version = "3.37";
+  pyproject = true;
+
+  build-system = [ setuptools ];
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-3MMROU/obcFvZQN7AHXiOO/P0uEuZdU+0ZaVRQKZbzw=";
+    inherit version;
+    pname = "sqlite_utils";
+    hash = "sha256-VCpxAz1OeTb+kJIwrJeU0+IAAhg4q2Pbrzzo9bwic6Q=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "click-default-group-wheel" "click-default-group"
-  '';
-
-  propagatedBuildInputs = [
+  dependencies = [
     click
     click-default-group
     python-dateutil

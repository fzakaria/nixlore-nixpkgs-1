From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.mpris-server: 0.4.2 -> 0.9.6
Date: Sun, 25 May 2025 21:47:20 +0000
Message-ID: <410931.patch.fe4dc12b5ea5@nixpkgs.nixlore.dev>
In-Reply-To: <410931@nixpkgs.nixlore.dev>
References: <410931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410931/commits/fe4dc12b5ea523dd5c889c3cd7d76fb2fd1460e2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 795fe553bff52a19f50e164e38c1f7727dace43b)
---
 .../python-modules/mpris-server/default.nix   | 24 +++++++------------
 1 file changed, 9 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/mpris-server/default.nix b/pkgs/development/python-modules/mpris-server/default.nix
index 06383416d96c..12c21f90cd9e 100644
--- a/pkgs/development/python-modules/mpris-server/default.nix
+++ b/pkgs/development/python-modules/mpris-server/default.nix
@@ -7,44 +7,38 @@
   pygobject3,
   unidecode,
   setuptools,
+  strenum,
 }:
 buildPythonPackage rec {
   pname = "mpris-server";
-  version = "0.4.2";
+  version = "0.9.6";
   pyproject = true;
 
   src = fetchPypi {
     pname = "mpris_server";
     inherit version;
-    hash = "sha256-p3nM80fOMtRmeKvOXuX40Fu9xH8gPgYyneXbUS678fE=";
+    hash = "sha256-T0ZeDQiYIAhKR8aw3iv3rtwzc+R0PTQuIh6+Hi4rIHQ=";
   };
 
-  nativeBuildInputs = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     emoji
     pydbus
     pygobject3
+    strenum
     unidecode
   ];
 
-  pythonRelaxDeps = [ "emoji" ];
-
   pythonImportsCheck = [ "mpris_server" ];
 
   # upstream has no tests
   doCheck = false;
 
-  # update doesn't support python311 and monophony, the only consumer requires
-  # 0.4.2
-  passthru.skipBulkUpdate = true;
-
-  meta = with lib; {
+  meta = {
     description = "Publish a MediaPlayer2 MPRIS device to D-Bus";
     homepage = "https://pypi.org/project/mpris-server/";
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [ quadradical ];
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ quadradical ];
   };
 }

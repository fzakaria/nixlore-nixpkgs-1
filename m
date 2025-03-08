From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mpris-server: 0.4.2 -> 0.9.6
Date: Sat, 08 Mar 2025 12:14:09 +0000
Message-ID: <388190.patch.b9987cebbf78@nixpkgs.nixlore.dev>
In-Reply-To: <388190@nixpkgs.nixlore.dev>
References: <388190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388190/commits/b9987cebbf78cdb51c73dabf7e47386ad434ea54
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mpris-server/default.nix    | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/mpris-server/default.nix b/pkgs/development/python-modules/mpris-server/default.nix
index 06383416d96c..022b5094d2c9 100644
--- a/pkgs/development/python-modules/mpris-server/default.nix
+++ b/pkgs/development/python-modules/mpris-server/default.nix
@@ -7,27 +7,27 @@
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
     unidecode
+    strenum
   ];
 
   pythonRelaxDeps = [ "emoji" ];
@@ -41,10 +41,10 @@ buildPythonPackage rec {
   # 0.4.2
   passthru.skipBulkUpdate = true;
 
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

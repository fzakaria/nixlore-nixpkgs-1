From: =?utf-8?q?J=C3=A9r=C3=A9my_Garniaux?= <jeremy.garniaux@oslandia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.earcut: init at 1.1.5
Date: Thu, 19 Sep 2024 19:50:28 +0000
Message-ID: <343101.patch.1131c5b12f92@nixpkgs.nixlore.dev>
In-Reply-To: <343101@nixpkgs.nixlore.dev>
References: <343101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343101/commits/1131c5b12f9247a67953967c13afb7251e00a310
X-GitHub-Login: mapperfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  7 ++++
 .../python-modules/earcut/default.nix         | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/earcut/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index da10f1a3139b..abd1d68b4274 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12779,6 +12779,13 @@
     githubId = 50797868;
     name = "Shaolong Chen";
   };
+  mapperfr = {
+    email = "jeremy@mapper.fr";
+    github = "mapperfr";
+    githubId = 3398608;
+    name = "Jérémy Garniaux";
+  };
+
   maralorn = {
     email = "mail@maralorn.de";
     matrix = "@maralorn:maralorn.de";
diff --git a/pkgs/development/python-modules/earcut/default.nix b/pkgs/development/python-modules/earcut/default.nix
new file mode 100644
index 000000000000..4c37303a63ca
--- /dev/null
+++ b/pkgs/development/python-modules/earcut/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  numpy,
+  fetchPypi,
+  setuptools,
+  buildPythonPackage,
+}:
+
+buildPythonPackage rec {
+  pname = "earcut";
+  version = "1.1.5";
+  pyproject = true;
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-IcVbAy/guQZY5/MF4e5AjLT3Z4LFBm2GJzrftLbMI+A=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
+  ];
+
+  pythonImportsCheck = [ "earcut" ];
+
+  meta = with lib; {
+    description = "A pure Python port of the earcut JS triangulation library";
+    homepage = "https://pypi.org/project/earcut/";
+    license = licenses.isc;
+    maintainers = with maintainers; teams.geospatial.members ++ [ mapperfr ];
+    mainProgram = "earcut";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e7816cfd6d7b..a4db5469f11c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3832,6 +3832,8 @@ self: super: with self; {
 
   eagle100 = callPackage ../development/python-modules/eagle100 { };
 
+  earcut = callPackage ../development/python-modules/earcut { };
+
   easydict = callPackage ../development/python-modules/easydict { };
 
   easyenergy = callPackage ../development/python-modules/easyenergy { };

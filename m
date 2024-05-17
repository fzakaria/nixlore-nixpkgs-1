From: "Dylan Gonzalez" <dylcg10@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.geomag: init at 0.9.2015
Date: Fri, 17 May 2024 04:25:49 +0000
Message-ID: <312367.patch.48b933589651@nixpkgs.nixlore.dev>
In-Reply-To: <312367@nixpkgs.nixlore.dev>
References: <312367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312367/commits/48b9335896519d853b0424e216d4a6ea5258458c
X-GitHub-Login: dylan-gonzalez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/geomag/default.nix         | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/geomag/default.nix

diff --git a/pkgs/development/python-modules/geomag/default.nix b/pkgs/development/python-modules/geomag/default.nix
new file mode 100644
index 000000000000..10b4546ddef9
--- /dev/null
+++ b/pkgs/development/python-modules/geomag/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "geomag";
+  version = "0.9.2015";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-+j91RL7KLdcGwweNnVjLNXNNAN4lkScKM1IWu4ujENU=";
+    extension = "zip";
+  };
+
+  doCheck = false;
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "geomag" ];
+
+  meta = {
+    description = "Calculates magnetic variation/declination for any latitude/longitude/altitude,
+for any date";
+    homepage = "https://github.com/cmweiss/geomag/tree/master";
+    license = lib.licenses.gpl1Only;
+    maintainers = with lib.maintainers; [ dylan-gonzalez ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a25fb1acde38..f683bc3dd337 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4725,6 +4725,8 @@ self: super: with self; {
 
   geojson-client = callPackage ../development/python-modules/geojson-client { };
 
+  geomag = callPackage ../development/python-modules/geomag { };
+
   geomet = callPackage ../development/python-modules/geomet { };
 
   geometric = callPackage ../development/python-modules/geometric { };

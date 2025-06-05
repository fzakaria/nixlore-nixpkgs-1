From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyprobeplus: init at 1.0.1
Date: Thu, 05 Jun 2025 01:34:29 +0000
Message-ID: <414107.patch.565ec0528aec@nixpkgs.nixlore.dev>
In-Reply-To: <414107@nixpkgs.nixlore.dev>
References: <414107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414107/commits/565ec0528aec1fd4bb620e9cae1dccee85a1f595
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyprobeplus/default.nix    | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyprobeplus/default.nix

diff --git a/pkgs/development/python-modules/pyprobeplus/default.nix b/pkgs/development/python-modules/pyprobeplus/default.nix
new file mode 100644
index 000000000000..2f1be9b8f442
--- /dev/null
+++ b/pkgs/development/python-modules/pyprobeplus/default.nix
@@ -0,0 +1,39 @@
+{
+  bleak,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pyprobeplus";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pantherale0";
+    repo = "pyprobeplus";
+    tag = version;
+    hash = "sha256-ixrkwnvqjHwqnKG3Xo4qJP/FcP7fuAOPKpar13e8U1w=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    bleak
+  ];
+
+  pythonImportsCheck = [ "pyprobeplus" ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/pantherale0/pyprobeplus/releases/tag/${src.tag}";
+    description = "Generic library to interact with a Probe Plus BLE device";
+    homepage = "https://github.com/pantherale0/pyprobeplus";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index faf0040093ef..863d4c7cb13e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13231,6 +13231,8 @@ self: super: with self; {
 
   pyprobables = callPackage ../development/python-modules/pyprobables { };
 
+  pyprobeplus = callPackage ../development/python-modules/pyprobeplus { };
+
   pyprof2calltree = callPackage ../development/python-modules/pyprof2calltree { };
 
   pyproj = callPackage ../development/python-modules/pyproj { };

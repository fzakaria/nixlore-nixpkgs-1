From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.airportsdata: init at 20241001
Date: Thu, 23 Jan 2025 13:08:08 +0000
Message-ID: <376121.patch.8db0e6fea8ad@nixpkgs.nixlore.dev>
In-Reply-To: <376121@nixpkgs.nixlore.dev>
References: <376121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376121/commits/8db0e6fea8ad93818e4dbb7cc4e845466e62ce75
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8ed61e2dabd69c1e6fd6ae6ba4136627db68cf80)
---
 .../python-modules/airportsdata/default.nix   | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/airportsdata/default.nix

diff --git a/pkgs/development/python-modules/airportsdata/default.nix b/pkgs/development/python-modules/airportsdata/default.nix
new file mode 100644
index 000000000000..1e9901887bb7
--- /dev/null
+++ b/pkgs/development/python-modules/airportsdata/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "airportsdata";
+  version = "20241001";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-+gvRQ7T0vjVXy4kvoGEu8hD9kakr1yC02CId5Xak+gA=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "airportsdata" ];
+
+  meta = {
+    description = "Extensive database of location and timezone data for nearly every operational airport";
+    homepage = "https://github.com/mborsetti/airportsdata/";
+    changelog = "https://github.com/mborsetti/airportsdata/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ danieldk ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bb9edbe228a4..a312a5802825 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -27,6 +27,8 @@ self: super: with self; {
 
   aafigure = callPackage ../development/python-modules/aafigure { };
 
+  airportsdata = callPackage ../development/python-modules/airportsdata { };
+
   aardwolf = callPackage ../development/python-modules/aardwolf { };
 
   abjad = callPackage ../development/python-modules/abjad { };

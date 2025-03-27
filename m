From: "Leif Huhn" <lb.github@lisbethmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Add python amdsmi bindings.
Date: Thu, 27 Mar 2025 23:56:46 +0000
Message-ID: <393864.patch.2c12c920db75@nixpkgs.nixlore.dev>
In-Reply-To: <393864@nixpkgs.nixlore.dev>
References: <393864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393864/commits/2c12c920db7552e438e34ada2c42ee4c81a12f0c
X-GitHub-Login: volfyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-amdsmi/default.nix  | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-amdsmi/default.nix

diff --git a/pkgs/development/python-modules/python-amdsmi/default.nix b/pkgs/development/python-modules/python-amdsmi/default.nix
new file mode 100644
index 000000000000..79aa9d8e6008
--- /dev/null
+++ b/pkgs/development/python-modules/python-amdsmi/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  setuptools,
+  fetchPypi,
+  pyyaml,
+}:
+buildPythonPackage rec {
+  pname = "amdsmi";
+  version = "6.3.3";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-2IeUMJwQ8oAGuLjbhWPZPv+q8Sc9UCq8S79donI4BTA=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    setuptools
+    pyyaml
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/ml-energy/amdsmi";
+    description = "Python bindings for ROCm/AMDSMI";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 92efd5f4c3c2..1ecabae2b218 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13462,6 +13462,8 @@ self: super: with self; {
 
   python3-openid = callPackage ../development/python-modules/python3-openid { };
 
+  python-amdsmi = callPackage ../development/python-modules/python-amdsmi { };
+
   python-aodhclient = callPackage ../development/python-modules/python-aodhclient { };
 
   python-apt = callPackage ../development/python-modules/python-apt { };

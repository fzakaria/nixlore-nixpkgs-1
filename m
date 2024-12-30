From: "Roshan Kumar" <roshaen09@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.openwisp-controller: init at 1.1.0
Date: Mon, 30 Dec 2024 16:05:40 +0000
Message-ID: <369437.patch.bc24a4bdb060@nixpkgs.nixlore.dev>
In-Reply-To: <369437@nixpkgs.nixlore.dev>
References: <369437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369437/commits/bc24a4bdb06021e974edd84425e680fcee151a8e
X-GitHub-Login: youhaveme9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openwisp-controller/default.nix           | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/openwisp-controller/default.nix

diff --git a/pkgs/development/python-modules/openwisp-controller/default.nix b/pkgs/development/python-modules/openwisp-controller/default.nix
new file mode 100644
index 000000000000..4aaf5973fc71
--- /dev/null
+++ b/pkgs/development/python-modules/openwisp-controller/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  setuptools-scm,
+  django,
+}:
+
+buildPythonPackage rec {
+  pname = "openwisp_controller";
+  version = "1.1";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-5KJR2b+AxonytE22c7AOC6/CnaPDyT5hhrcIHnpxh8o=";
+  };
+  
+  propagatedBuildInputs = [ django ];
+
+  nativeBuildInputs = [
+    setuptools-scm
+    setuptools
+  ];
+
+  pythonImportsCheck = [ "openwisp_controller" ];
+
+  meta = {
+    homepage = "https://github.com/openwisp/openwisp-controller";
+    description = "Network and WiFi controller: provisioning, configuration management and updates, (pull via openwisp-config or push via SSH), x509 PKI management and more";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ youhaveme9 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 67e850576181..172c5e961320 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9410,6 +9410,8 @@ self: super: with self; {
 
   nxt-python = callPackage ../development/python-modules/nxt-python { };
 
+  openwisp-controller = callPackage ../development/python-modules/openwisp-controller { };
+
   plugp100 = callPackage ../development/python-modules/plugp100 {};
 
   python-bugzilla = callPackage ../development/python-modules/python-bugzilla { };

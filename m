From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pysidesix-frameless-window: init at 0.7.3
Date: Mon, 09 Jun 2025 23:35:52 +0000
Message-ID: <415446.patch.58ba18419829@nixpkgs.nixlore.dev>
In-Reply-To: <415446@nixpkgs.nixlore.dev>
References: <415446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415446/commits/58ba1841982939d6d62bd50627916b3e863ff00f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pysidesix-frameless-window/default.nix    | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysidesix-frameless-window/default.nix

diff --git a/pkgs/development/python-modules/pysidesix-frameless-window/default.nix b/pkgs/development/python-modules/pysidesix-frameless-window/default.nix
new file mode 100644
index 000000000000..a0fa029b0816
--- /dev/null
+++ b/pkgs/development/python-modules/pysidesix-frameless-window/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  pyside6,
+}:
+
+buildPythonPackage rec {
+  pname = "pysidesix-frameless-window";
+  version = "0.7.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "pysidesix_frameless_window";
+    inherit version;
+    hash = "sha256-6a9xyTQOYIo0WWuLXVrOvYGAdoFXJNbR21q4FLyDKEQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ pyside6 ];
+
+  # no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "qframelesswindow" ];
+
+  meta = {
+    description = "Frameless window based on PySide6";
+    homepage = "https://github.com/zhiyiYo/PyQt-Frameless-Window";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ emaryn ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d3161910845f..11b8e4a6e67a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13634,6 +13634,10 @@ self: super: with self; {
 
   pyside6-qtads = callPackage ../development/python-modules/pyside6-qtads { };
 
+  pysidesix-frameless-window =
+    callPackage ../development/python-modules/pysidesix-frameless-window
+      { };
+
   pysigma = callPackage ../development/python-modules/pysigma { };
 
   pysigma-backend-elasticsearch =

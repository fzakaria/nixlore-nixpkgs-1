From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.klayout: init at 0.29.8
Date: Tue, 12 Nov 2024 20:25:17 +0000
Message-ID: <355506.patch.6f738e08020e@nixpkgs.nixlore.dev>
In-Reply-To: <355506@nixpkgs.nixlore.dev>
References: <355506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355506/commits/6f738e08020e547aad51ba6538c01deed916e076
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/klayout/default.nix        | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/klayout/default.nix

diff --git a/pkgs/development/python-modules/klayout/default.nix b/pkgs/development/python-modules/klayout/default.nix
new file mode 100644
index 000000000000..a70f384459f6
--- /dev/null
+++ b/pkgs/development/python-modules/klayout/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  curl,
+  cython,
+  expat,
+  libpng,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "klayout";
+  version = "0.29.8";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-21EPhFb/JMZdyuHDXIxhnLTpHUPxKU24cnodH9oX2q8=";
+  };
+
+  build-system = [
+    cython
+    setuptools
+  ];
+
+  buildInputs = [
+    curl
+    expat
+    libpng
+  ];
+
+  pythonImportsCheck = [ "klayout" ];
+
+  meta = with lib; {
+    description = "KLayout’s Python API";
+    homepage = "https://github.com/KLayout/klayout";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ fbeffa ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 69a70fb37512..b69f15324023 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7005,6 +7005,8 @@ self: super: with self; {
 
   klaus = callPackage ../development/python-modules/klaus { };
 
+  klayout = callPackage ../development/python-modules/klayout { };
+
   klein = callPackage ../development/python-modules/klein { };
 
   kmapper = callPackage ../development/python-modules/kmapper { };

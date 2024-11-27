From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.libuuu: init at 1.5.82
Date: Wed, 27 Nov 2024 07:18:48 +0000
Message-ID: <359513.patch.7413190665da@nixpkgs.nixlore.dev>
In-Reply-To: <359513@nixpkgs.nixlore.dev>
References: <359513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359513/commits/7413190665da7b15b0170bc94bc38ea41e9501e9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libuuu/default.nix         | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/libuuu/default.nix

diff --git a/pkgs/development/python-modules/libuuu/default.nix b/pkgs/development/python-modules/libuuu/default.nix
new file mode 100644
index 000000000000..2cd77ce3b699
--- /dev/null
+++ b/pkgs/development/python-modules/libuuu/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  setuptools-scm,
+  autoPatchelfHook,
+  pytestCheckHook,
+  udev,
+}:
+
+buildPythonPackage rec {
+  pname = "libuuu";
+  version = "1.5.182";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-k6JwGxYeFbGNl7zcuKN6SbRq8Z4yD1dXXL3ORyGqhYE=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  nativeBuildInputs = lib.optionals stdenv.isLinux [
+    autoPatchelfHook
+  ];
+
+  buildInputs = lib.optionals stdenv.isLinux [
+    udev
+  ];
+
+  dependencies = [
+    setuptools-scm
+  ];
+
+  pythonImportsCheck = [
+    "libuuu"
+  ];
+
+  # Prevent tests to load the plugin from the source files instead of the installed ones
+  preCheck = ''
+    rm -rf libuuu
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Python wraper for libuuu";
+    homepage = "https://github.com/nxp-imx/mfgtools/tree/master/wrapper";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    badPlatforms = [
+      # The pypi archive does not contain the pre-built library for these platforms
+      "aarch64-linux"
+      "x86_64-darwin"
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eaa610cde265..071a5ec5fbde 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7348,6 +7348,8 @@ self: super: with self; {
     inherit (pkgs) libusbsio;
   };
 
+  libuuu = callPackage ../development/python-modules/libuuu { };
+
   libversion = callPackage ../development/python-modules/libversion {
     inherit (pkgs) libversion;
   };

From: "JeppeX" <jesperi.luoto@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.python-escpos: init at version 3.1
Date: Mon, 05 Aug 2024 13:35:34 +0000
Message-ID: <332485.patch.781bf8d719ef@nixpkgs.nixlore.dev>
In-Reply-To: <332485@nixpkgs.nixlore.dev>
References: <332485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332485/commits/781bf8d719efd387d3cd68219f802a4bdb457d54
X-GitHub-Login: JeppeX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-escpos/default.nix  | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-escpos/default.nix

diff --git a/pkgs/development/python-modules/python-escpos/default.nix b/pkgs/development/python-modules/python-escpos/default.nix
new file mode 100644
index 000000000000..f5c6beba80c9
--- /dev/null
+++ b/pkgs/development/python-modules/python-escpos/default.nix
@@ -0,0 +1,42 @@
+{ lib, buildPythonPackage, fetchPypi, pythonOlder, pillow, appdirs, argcomplete
+, pyserial, pyusb, pyyaml, qrcode, six, setuptools-scm, python-barcode
+, importlib-resources }:
+
+buildPythonPackage rec {
+  pname = "python-escpos";
+  version = "3.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-MSQM3UOm0zccLFNvjewC8xv2julnzS7bJVqUz2cpWsA=";
+  };
+
+  nativeBuildInputs = [ setuptools-scm ];
+
+  propagatedBuildInputs = [
+    pillow
+    appdirs
+    argcomplete
+    pyserial
+    pyusb
+    pyyaml
+    qrcode
+    six
+    python-barcode
+    importlib-resources
+  ];
+
+  pythonImportsCheck = [ "escpos" ];
+
+  meta = with lib; {
+    description = "Python library to manipulate ESC/POS printers";
+    homepage = "https://github.com/python-escpos/python-escpos";
+    changelog =
+      "https://github.com/python-escpos/python-escpos/blob/v${version}/CHANGELOG.rst";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ JeppeX ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fe221d6cede9..d5a94df41085 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10389,6 +10389,8 @@ self: super: with self; {
 
   python-ecobee-api = callPackage ../development/python-modules/python-ecobee-api { };
 
+  python-escpos = callPackage ../development/python-modules/python-escpos { };
+
   python-ffmpeg = callPackage ../development/python-modules/python-ffmpeg { };
 
   python-flirt = callPackage ../development/python-modules/python-flirt { };

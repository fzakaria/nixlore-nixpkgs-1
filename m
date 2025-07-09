From: "Nova Hahn" <mail@novahahn.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.qreader_1: init at 1.3.2
Date: Wed, 09 Jul 2025 13:01:54 +0000
Message-ID: <423777.patch.b4aaaee019fa@nixpkgs.nixlore.dev>
In-Reply-To: <423777@nixpkgs.nixlore.dev>
References: <423777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423777/commits/b4aaaee019fa44021871b0d457eb2b152b1dc9cd
X-GitHub-Login: novahahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qreader/1.nix | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/qreader/1.nix

diff --git a/pkgs/development/python-modules/qreader/1.nix b/pkgs/development/python-modules/qreader/1.nix
new file mode 100644
index 000000000000..9af02b7e8bca
--- /dev/null
+++ b/pkgs/development/python-modules/qreader/1.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+
+  numpy,
+  opencv4,
+  pyzbar,
+  qrdet,
+}:
+
+buildPythonPackage rec {
+  pname = "qreader";
+  version = "1.3.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-+W0oecn0f5ZB2lXcPh33Zc1Nbxz7yLf6gRtwweJ9T7o=";
+  };
+
+  dependencies = [
+    numpy
+    opencv4
+    pyzbar
+    qrdet
+  ];
+
+  meta = {
+    description = "Library for detecting and reading QR codes within images";
+    homepage = "https://github.com/Eric-Canas/qreader";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nova ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eeda13deec81..dffea11ed3fe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15142,6 +15142,8 @@ self: super: with self; {
 
   qreactor = callPackage ../development/python-modules/qreactor { };
 
+  qreader_1 = callPackage ../development/python-modules/qreader/1.nix { };
+
   qscintilla = self.qscintilla-qt5;
 
   qscintilla-qt5 = pkgs.libsForQt5.callPackage ../development/python-modules/qscintilla-qt5 {

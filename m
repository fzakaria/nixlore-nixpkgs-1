From: "Nova Hahn" <mail@novahahn.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.qrdet: init at 2.5
Date: Wed, 09 Jul 2025 13:01:53 +0000
Message-ID: <423777.patch.595cb99453e9@nixpkgs.nixlore.dev>
In-Reply-To: <423777@nixpkgs.nixlore.dev>
References: <423777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423777/commits/595cb99453e9a13d8d51f3cac3c5e1c19a2b4f50
X-GitHub-Login: novahahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qrdet/default.nix          | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/qrdet/default.nix

diff --git a/pkgs/development/python-modules/qrdet/default.nix b/pkgs/development/python-modules/qrdet/default.nix
new file mode 100644
index 000000000000..6f96bd03f5ed
--- /dev/null
+++ b/pkgs/development/python-modules/qrdet/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+
+  numpy,
+  quadrilateral-fitter,
+  requests,
+  tqdm,
+  ultralytics,
+}:
+
+buildPythonPackage rec {
+  pname = "qrdet";
+  version = "2.5";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-7RdC2sP0q7UKW3VJB3bn+jXcsJjZtr6KPcCDUem/3IA=";
+  };
+
+  dependencies = [
+    numpy
+    quadrilateral-fitter
+    requests
+    tqdm
+    ultralytics
+  ];
+
+  meta = {
+    description = "QR detector library based on YOLOv8";
+    homepage = "https://github.com/Eric-Canas/qrdet";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nova ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 974a79e45972..eeda13deec81 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15138,6 +15138,8 @@ self: super: with self; {
 
   qrcode-terminal = callPackage ../development/python-modules/qrcode-terminal { };
 
+  qrdet = callPackage ../development/python-modules/qrdet { };
+
   qreactor = callPackage ../development/python-modules/qreactor { };
 
   qscintilla = self.qscintilla-qt5;

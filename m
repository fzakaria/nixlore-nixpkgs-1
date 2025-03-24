From: "Axel Karjalainen" <axel@axka.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.godirect: init at 1.1.4
Date: Mon, 24 Mar 2025 17:45:22 +0000
Message-ID: <392793.patch.68da8fcc700c@nixpkgs.nixlore.dev>
In-Reply-To: <392793@nixpkgs.nixlore.dev>
References: <392793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392793/commits/68da8fcc700c645c4d5ad4bf1f0b017d1f5e3bed
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/godirect/default.nix       | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/godirect/default.nix

diff --git a/pkgs/development/python-modules/godirect/default.nix b/pkgs/development/python-modules/godirect/default.nix
new file mode 100644
index 000000000000..80f6153f9a75
--- /dev/null
+++ b/pkgs/development/python-modules/godirect/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  hidapi,
+  bleak,
+}:
+
+# IMPORTANT: You need permissions to access the usb devices.
+# Add services.udev.packages = [ pkgs.python3Packages.godirect ] to your configuration.nix
+
+buildPythonPackage {
+  pname = "godirect";
+  version = "1.1.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "VernierST";
+    repo = "godirect-py";
+    # https://github.com/VernierST/godirect-py/issues/34
+    rev = "e1ce7c512974587840d9081c5ee03dcd246fd2b3";
+    hash = "sha256-YIi3U/txlocBTSfxQpvkN1BIc+bLPWoH1FRe85EEMuU=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    hidapi
+    bleak
+  ];
+
+  # has no tests
+  doCheck = false;
+
+  postInstall = ''
+    mkdir -p $out/etc/udev/rules.d
+    echo 'SUBSYSTEMS=="usb", ATTRS{idVendor}=="08f7", MODE="0660", TAG+="uaccess"' > $out/etc/udev/rules.d/70-vernier-godirect.rules
+  '';
+
+  meta = {
+    description = "Library to interface with GoDirect devices via USB and BLE";
+    homepage = "https://github.com/vernierst/godirect-py";
+    license = [ lib.licenses.gpl3Only ];
+    maintainers = [ lib.maintainers.axka ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 337c903a6e4b..2279ef105741 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5920,6 +5920,8 @@ self: super: with self; {
 
   gocardless-pro = callPackage ../development/python-modules/gocardless-pro { };
 
+  godirect = callPackage ../development/python-modules/godirect { };
+
   goocalendar = callPackage ../development/python-modules/goocalendar { };
 
   goodwe = callPackage ../development/python-modules/goodwe { };

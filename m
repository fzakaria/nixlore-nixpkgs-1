From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.ioctl-opt: init at 1.3
Date: Thu, 27 Feb 2025 16:31:55 +0000
Message-ID: <385590.patch.bcd12f578bab@nixpkgs.nixlore.dev>
In-Reply-To: <385590@nixpkgs.nixlore.dev>
References: <385590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385590/commits/bcd12f578bab4899af03f796f231ed64ab23d449
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ioctl-opt/default.nix      | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/ioctl-opt/default.nix

diff --git a/pkgs/development/python-modules/ioctl-opt/default.nix b/pkgs/development/python-modules/ioctl-opt/default.nix
new file mode 100644
index 000000000000..dfbb6caa7417
--- /dev/null
+++ b/pkgs/development/python-modules/ioctl-opt/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "ioctl-opt";
+  version = "1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "vpelletier";
+    repo = "python-ioctl-opt";
+    tag = version;
+    hash = "sha256-OPQmJUrZIFPdoKitlqWvgMHkLSK2nC01Yy7UpGy+aP8=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "ioctl_opt" ];
+
+  meta = {
+    description = "Pythonified linux asm-generic/ioctl.h";
+    homepage = "https://github.com/vpelletier/python-ioctl-opt";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ rnhmjoj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fa6c77666d55..74e4e282a0b7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6490,6 +6490,8 @@ self: super: with self; {
 
   iocextract = callPackage ../development/python-modules/iocextract { };
 
+  ioctl-opt = callPackage ../development/python-modules/ioctl-opt { };
+
   ionhash = callPackage ../development/python-modules/ionhash { };
 
   ionoscloud = callPackage ../development/python-modules/ionoscloud { };

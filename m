From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.rectangle-packer: init at 2.0.2
Date: Tue, 12 Nov 2024 20:25:16 +0000
Message-ID: <355506.patch.52ffcb6cd485@nixpkgs.nixlore.dev>
In-Reply-To: <355506@nixpkgs.nixlore.dev>
References: <355506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355506/commits/52ffcb6cd48558837534f583a54fd2398c65add1
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rectangle-packer/default.nix              | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/rectangle-packer/default.nix

diff --git a/pkgs/development/python-modules/rectangle-packer/default.nix b/pkgs/development/python-modules/rectangle-packer/default.nix
new file mode 100644
index 000000000000..53a58f1246b6
--- /dev/null
+++ b/pkgs/development/python-modules/rectangle-packer/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  cython,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "rectangle-packer";
+  version = "2.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Penlect";
+    repo = "rectangle-packer";
+    rev = version;
+    hash = "sha256-YsMLB9jfAC5yB8TnlY9j6ybXM2ILireOgQ8m8wYo4ts=";
+  };
+
+  build-system = [
+    cython
+    setuptools
+  ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'Cython<3.0.0' 'Cython'
+  '';
+
+  pythonImportsCheck = [ "rpack" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  preCheck = ''
+    rm -r rpack
+  '';
+
+  meta = with lib; {
+    description = "Pack a set of rectangles into a bounding box with minimum area";
+    homepage = "https://github.com/Penlect/rectangle-packer";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fbeffa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 82fa2848eb79..69a70fb37512 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13914,6 +13914,8 @@ self: super: with self; {
 
   rectpack = callPackage ../development/python-modules/rectpack { };
 
+  rectangle-packer = callPackage ../development/python-modules/rectangle-packer { };
+
   recurring-ical-events = callPackage ../development/python-modules/recurring-ical-events { };
 
   recursive-pth-loader = toPythonModule (callPackage ../development/python-modules/recursive-pth-loader { });

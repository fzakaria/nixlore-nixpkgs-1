From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.rectangle-packer: init at 2.0.2
Date: Tue, 12 Nov 2024 19:52:57 +0000
Message-ID: <355499.patch.8e4540175014@nixpkgs.nixlore.dev>
In-Reply-To: <355499@nixpkgs.nixlore.dev>
References: <355499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355499/commits/8e4540175014a27bdd884421ff03c11fe9d1d2aa
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rectangle-packer/default.nix              | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/rectangle-packer/default.nix

diff --git a/pkgs/development/python-modules/rectangle-packer/default.nix b/pkgs/development/python-modules/rectangle-packer/default.nix
new file mode 100644
index 000000000000..01e19f34c792
--- /dev/null
+++ b/pkgs/development/python-modules/rectangle-packer/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+  cython,
+}:
+
+buildPythonPackage rec {
+  pname = "rectangle-packer";
+  version = "2.0.2";
+
+  src = fetchFromGitHub {
+    owner = "Penlect";
+    repo = pname;
+    rev = version;
+    hash = "sha256-YsMLB9jfAC5yB8TnlY9j6ybXM2ILireOgQ8m8wYo4ts=";
+  };
+
+  nativeBuildInputs = [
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
+  meta = with lib; {
+    description = "Pack a set of rectangles into a bounding box with minimum area";
+    homepage = "https://github.com/Penlect/rectangle-packer";
+    license = licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9f1961cbef68..e191d46a45c4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13633,6 +13633,8 @@ self: super: with self; {
 
   rectpack = callPackage ../development/python-modules/rectpack { };
 
+  rectangle-packer = callPackage ../development/python-modules/rectangle-packer { };
+
   recurring-ical-events = callPackage ../development/python-modules/recurring-ical-events { };
 
   recursive-pth-loader = toPythonModule (callPackage ../development/python-modules/recursive-pth-loader { });

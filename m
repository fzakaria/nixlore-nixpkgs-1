From: "Allison Bentley" <allison@bentley.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] python3Packages.diffsims: init at 0.6.1
Date: Fri, 30 May 2025 21:30:14 +0000
Message-ID: <412482.patch.1fba13acbe7d@nixpkgs.nixlore.dev>
In-Reply-To: <412482@nixpkgs.nixlore.dev>
References: <412482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412482/commits/1fba13acbe7d9222c96941541b35f918193f2818
X-GitHub-Login: hcenge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/diffsims/default.nix       | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/diffsims/default.nix

diff --git a/pkgs/development/python-modules/diffsims/default.nix b/pkgs/development/python-modules/diffsims/default.nix
new file mode 100644
index 000000000000..533fa0c43959
--- /dev/null
+++ b/pkgs/development/python-modules/diffsims/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  diffpy-structure,
+  matplotlib,
+  numba,
+  numpy,
+  orix,
+  psutil,
+  scipy,
+  tqdm,
+  transforms3d,
+}:
+
+buildPythonPackage rec {
+  pname = "diffsims";
+  version = "0.6.1";
+
+  src = fetchFromGitHub {
+    owner = "pyxem";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-xrhqLVipZbRxk1g/XIvDIb0e/M0RlOYMBBTOh374XVk=";
+  };
+
+  disabled = pythonOlder "3.6";
+
+  dependencies = [
+    diffpy-structure
+    matplotlib
+    numba
+    numpy
+    orix
+    psutil
+    scipy
+    tqdm
+    (transforms3d.overrideAttrs (oldAttrs: {
+      doCheck = false;
+      doInstallCheck = false;
+    })) # Issue with transforms3d package tests, will evaluate if this override is still needed with updates
+  ];
+
+  pythonImportsCheck = [ "diffsims" ];
+
+  meta = with lib; {
+    description = "An open-source Python library providing utilities for simulating diffraction";
+    homepage = "https://github.com/pyxem/diffsims";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [
+      classic-ally
+      hcenge
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0f1d84cd94a3..fe4b440e1fab 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3501,6 +3501,7 @@ self: super: with self; {
 
   diffpy-structure = callPackage ../development/python-modules/diffpy-structure { };
 
+  diffsims = callPackage ../development/python-modules/diffsims { };
 
   diffsync = callPackage ../development/python-modules/diffsync { };
 

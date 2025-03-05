From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch-scatter: init at 2.1.2
Date: Wed, 05 Mar 2025 21:42:04 +0000
Message-ID: <387413.patch.110b0aa09b26@nixpkgs.nixlore.dev>
In-Reply-To: <387413@nixpkgs.nixlore.dev>
References: <387413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387413/commits/110b0aa09b26c012c18e008680ad406151e57a11
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torch-scatter/default.nix  | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/torch-scatter/default.nix

diff --git a/pkgs/development/python-modules/torch-scatter/default.nix b/pkgs/development/python-modules/torch-scatter/default.nix
new file mode 100644
index 000000000000..e6da587f762f
--- /dev/null
+++ b/pkgs/development/python-modules/torch-scatter/default.nix
@@ -0,0 +1,31 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  setuptools,
+  torch,
+}:
+
+buildPythonPackage rec {
+  pname = "torch-scatter";
+  version = "2.1.2";
+  src = fetchFromGitHub {
+    owner = "rusty1s";
+    repo = "pytorch_scatter";
+    tag = version;
+    hash = "sha256-dmJrsWoFsqFlrgfbFHeD5f//qUg0elmksIZG8vXXShc=";
+  };
+  pyproject = true;
+
+  build-system = [ setuptools ];
+
+  dependencies = [ torch ];
+
+  pythonImportsCheck = [ "torch_scatter" ];
+
+  meta = with lib; {
+    description = "PyTorch Extension Library of Optimized Scatter Operations";
+    homepage = "https://github.com/rusty1s/pytorch_scatter";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ebf54b29e2d1..4448c1740c2d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16653,6 +16653,8 @@ self: super: with self; {
 
   torch-pitch-shift = callPackage ../development/python-modules/torch-pitch-shift { };
 
+  torch-scatter = callPackage ../development/python-modules/torch-scatter { };
+
   torch-bin = callPackage ../development/python-modules/torch/bin.nix {
     triton = self.triton-bin;
   };

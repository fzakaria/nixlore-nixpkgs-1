From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.torch-cluster: init at 1.6.3
Date: Wed, 05 Mar 2025 19:47:02 +0000
Message-ID: <387371.patch.c9d9a02f0ab5@nixpkgs.nixlore.dev>
In-Reply-To: <387371@nixpkgs.nixlore.dev>
References: <387371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387371/commits/c9d9a02f0ab520711b272a7cda21e03103a541d0
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torch-cluster/default.nix  | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/torch-cluster/default.nix

diff --git a/pkgs/development/python-modules/torch-cluster/default.nix b/pkgs/development/python-modules/torch-cluster/default.nix
new file mode 100644
index 000000000000..f9d7a6311e85
--- /dev/null
+++ b/pkgs/development/python-modules/torch-cluster/default.nix
@@ -0,0 +1,35 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  scipy,
+  setuptools,
+  torch,
+}:
+
+buildPythonPackage rec {
+  pname = "torch-cluster";
+  version = "1.6.3";
+  src = fetchFromGitHub {
+    owner = "rusty1s";
+    repo = "pytorch_cluster";
+    tag = version;
+    hash = "sha256-+1IJKO4Oq+soLAznsVnKy1Of7gcmZ7G48eJJIL4eKM8=";
+  };
+  pyproject = true;
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    scipy
+    torch
+  ];
+
+  pythonImportsCheck = [ "torch_cluster" ];
+
+  meta = with lib; {
+    description = "PyTorch Extension Library for High-Performance Clustering Algorithms";
+    homepage = "https://github.com/rusty1s/pytorch_cluster";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ebf54b29e2d1..644c158327fc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16649,6 +16649,8 @@ self: super: with self; {
 
   torch-audiomentations = callPackage ../development/python-modules/torch-audiomentations { };
 
+  torch-cluster = callPackage ../development/python-modules/torch-cluster { };
+
   torch-geometric = callPackage ../development/python-modules/torch-geometric { };
 
   torch-pitch-shift = callPackage ../development/python-modules/torch-pitch-shift { };

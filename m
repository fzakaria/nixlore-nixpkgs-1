From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.torchbench: init at 0.0.31
Date: Fri, 18 Oct 2024 07:10:20 +0000
Message-ID: <349472.patch.1f8a363d2966@nixpkgs.nixlore.dev>
In-Reply-To: <349472@nixpkgs.nixlore.dev>
References: <349472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349472/commits/1f8a363d2966628423d23419b3380f3c5085526d
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchbench/default.nix     | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/torchbench/default.nix

diff --git a/pkgs/development/python-modules/torchbench/default.nix b/pkgs/development/python-modules/torchbench/default.nix
new file mode 100644
index 000000000000..3593ae792130
--- /dev/null
+++ b/pkgs/development/python-modules/torchbench/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  numpy,
+  opencv4,
+  sotabenchapi,
+  torch,
+  torchvision,
+  tqdm,
+}:
+
+let
+  version = "0.0.31";
+  pname = "torchbench";
+in
+buildPythonPackage {
+  inherit pname version;
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-EBZzcnRT50KREIOPrr/OZTJ4639ZUEejcelh3QSBcZ8=";
+  };
+
+  # requirements.txt is missing in the Pypi archive and this makes the setup.py script fails
+  postPatch = ''
+    touch requirements.txt
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
+    opencv4
+    sotabenchapi
+    torch
+    torchvision
+    tqdm
+  ];
+
+  pythonImportsCheck = [
+    "torchbench"
+  ];
+
+  # No tests
+  doCheck = false;
+
+  meta = {
+    description = "Easily benchmark machine learning models in PyTorch";
+    homepage = "https://github.com/paperswithcode/torchbench";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3b0a36a5925e..3a65e161ce41 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15778,6 +15778,8 @@ self: super: with self; {
     triton = self.triton-bin;
   };
 
+  torchbench = callPackage ../development/python-modules/torchbench { };
+
   torchsnapshot = callPackage ../development/python-modules/torchsnapshot { };
 
   torchWithCuda = self.torch.override {

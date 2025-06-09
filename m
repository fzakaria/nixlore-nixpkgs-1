From: =?utf-8?q?Anders_Christiansen_S=C3=B8rby?= <anders@sorby.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.autoray: init at 0.8.4
Date: Mon, 09 Jun 2025 16:35:40 +0000
Message-ID: <415364.patch.9a6664318337@nixpkgs.nixlore.dev>
In-Reply-To: <415364@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364/commits/9a6664318337933fca8a980774b54fe7b29ce0d8
X-GitHub-Login: Anderssorby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Test with pytest
---
 .../python-modules/autoray/default.nix        | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/autoray/default.nix

diff --git a/pkgs/development/python-modules/autoray/default.nix b/pkgs/development/python-modules/autoray/default.nix
new file mode 100644
index 000000000000..da9cdf64eb71
--- /dev/null
+++ b/pkgs/development/python-modules/autoray/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  pythonOlder,
+  hatchling,
+  hatch-vcs,
+  # test
+  pytestCheckHook,
+  numpy,
+  scipy,
+}:
+
+buildPythonPackage rec {
+  pname = "autoray";
+  version = "0.8.4";
+  pyproject = true;
+
+  disabled = pythonOlder "3.13";
+
+  src = fetchFromGitHub {
+    owner = "jcmgray";
+    repo = "autoray";
+    tag = "v${version}";
+    hash = "sha256-qpkbrmAhtubj+kmG2LotT5nV39JCoa0k8dPck3xNOrM=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  doCheck = true;
+
+  pythonImportsCheck = [ "autoray" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    numpy
+    scipy
+  ];
+
+  meta = {
+    homepage = "https://github.com/jcmgray/autoray";
+    description = "Abstract your array operations";
+    maintainers = with lib.maintainers; [ anderscs ];
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5d056a658f6d..179b7e4865ef 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1236,6 +1236,8 @@ self: super: with self; {
 
   autopxd2 = callPackage ../development/python-modules/autopxd2 { };
 
+  autoray = callPackage ../development/python-modules/autoray { };
+
   autoslot = callPackage ../development/python-modules/autoslot { };
 
   av = callPackage ../development/python-modules/av { };

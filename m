From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] python3Packages.pytorch-wpe: init at 0.0.1
Date: Sat, 14 Dec 2024 08:52:47 +0000
Message-ID: <365139.patch.1e06221c5da2@nixpkgs.nixlore.dev>
In-Reply-To: <365139@nixpkgs.nixlore.dev>
References: <365139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365139/commits/1e06221c5da2c29db0d8f65fd9a89f5829acf6a4
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytorch-wpe/default.nix    | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytorch-wpe/default.nix

diff --git a/pkgs/development/python-modules/pytorch-wpe/default.nix b/pkgs/development/python-modules/pytorch-wpe/default.nix
new file mode 100644
index 000000000000..05e322a62881
--- /dev/null
+++ b/pkgs/development/python-modules/pytorch-wpe/default.nix
@@ -0,0 +1,34 @@
+{
+  fetchFromGitHub,
+  lib,
+  buildPythonPackage,
+  # Dependencies
+  numpy,
+  torch,
+  torch-complex,
+}:
+buildPythonPackage rec {
+  pname = "pytorch-wpe";
+  version = "0.0.1";
+  src = fetchFromGitHub {
+    owner = "nttcslab-sp";
+    repo = "dnn_wpe";
+    tag = "v${version}";
+    hash = "sha256-DcT0NnnbcSYYyVpH7JqAnpjOANS2INBYQLV9Qx3BwZw=";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    torch
+    torch-complex
+  ];
+
+  pythonImportsCheck = [ "pytorch_wpe" ];
+
+  meta = {
+    maintainers = with lib.maintainers; [ xddxdd ];
+    description = "WPE implementation using PyTorch";
+    homepage = "https://github.com/nttcslab-sp/dnn_wpe";
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 148bd0a9c282..dfa7e33e9b5f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13357,6 +13357,8 @@ self: super: with self; {
 
   pytorch-pfn-extras = callPackage ../development/python-modules/pytorch-pfn-extras { };
 
+  pytorch-wpe = callPackage ../development/python-modules/pytorch-wpe { };
+
   pytraccar = callPackage ../development/python-modules/pytraccar { };
 
   pytradfri = callPackage ../development/python-modules/pytradfri { };

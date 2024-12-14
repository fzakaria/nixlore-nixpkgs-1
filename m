From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] python3Packages.vector-quantize-pytorch: init at 1.20.11
Date: Sat, 14 Dec 2024 08:52:43 +0000
Message-ID: <365139.patch.ce1b5563a264@nixpkgs.nixlore.dev>
In-Reply-To: <365139@nixpkgs.nixlore.dev>
References: <365139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365139/commits/ce1b5563a26497c2182b8e9955840a1f0849431c
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vector-quantize-pytorch/default.nix       | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/vector-quantize-pytorch/default.nix

diff --git a/pkgs/development/python-modules/vector-quantize-pytorch/default.nix b/pkgs/development/python-modules/vector-quantize-pytorch/default.nix
new file mode 100644
index 000000000000..74b4334d6efa
--- /dev/null
+++ b/pkgs/development/python-modules/vector-quantize-pytorch/default.nix
@@ -0,0 +1,38 @@
+{
+  fetchFromGitHub,
+  lib,
+  buildPythonPackage,
+  # Dependencies
+  einops,
+  einx,
+  hatchling,
+  torch,
+}:
+buildPythonPackage rec {
+  pname = "vector-quantize-pytorch";
+  version = "1.20.11";
+  src = fetchFromGitHub {
+    owner = "lucidrains";
+    repo = "vector-quantize-pytorch";
+    tag = version;
+    hash = "sha256-2Vi7q5N/xWsfu5KXk9rqbe0F40ufVjQyXkdPw/zPE4k=";
+  };
+
+  pyproject = true;
+
+  propagatedBuildInputs = [
+    einops
+    einx
+    hatchling
+    torch
+  ];
+
+  pythonImportsCheck = [ "vector_quantize_pytorch" ];
+
+  meta = {
+    maintainers = with lib.maintainers; [ xddxdd ];
+    description = "Vector (and Scalar) Quantization, in Pytorch";
+    homepage = "https://github.com/lucidrains/vector-quantize-pytorch";
+    license = with lib.licenses; [ mit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8aa17ad9b50e..00cc6a35d54d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17589,6 +17589,8 @@ self: super: with self; {
 
   vector = callPackage ../development/python-modules/vector { };
 
+  vector-quantize-pytorch = callPackage ../development/python-modules/vector-quantize-pytorch { };
+
   vehicle = callPackage ../development/python-modules/vehicle { };
 
   vega = callPackage ../development/python-modules/vega { };

From: "hakan-demirli" <ehdemirli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.local-attention: init at 1.9.15
Date: Wed, 27 Nov 2024 05:04:21 +0000
Message-ID: <359494.patch.f6def22d89df@nixpkgs.nixlore.dev>
In-Reply-To: <359494@nixpkgs.nixlore.dev>
References: <359494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359494/commits/f6def22d89dfce156023272266944600dbcbe55d
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../local-attention/default.nix               | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/local-attention/default.nix

diff --git a/pkgs/development/python-modules/local-attention/default.nix b/pkgs/development/python-modules/local-attention/default.nix
new file mode 100644
index 000000000000..bfe3398060c4
--- /dev/null
+++ b/pkgs/development/python-modules/local-attention/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  torch,
+  einops,
+  fetchurl,
+  setuptools,
+}:
+buildPythonPackage {
+  pname = "local-attention";
+  version = "1.9.15";
+  format = "wheel";
+
+  src = fetchurl {
+    url = "https://files.pythonhosted.org/packages/86/88/1a952205a1f40c38ff3c956d245ff4f0579208ba5859c05124b2d937dcc5/local_attention-1.9.15-py3-none-any.whl";
+    sha256 = "sha256-0wVb24fBqKaMZ5W4SbRT6pwq2w3EJtcvcb1T+Evm4Ns=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    torch
+    einops
+  ];
+
+  pythonImportsCheck = [
+    "local_attention"
+  ];
+
+  meta = {
+    description = "Local attention, window with lookback, for language modeling";
+    homepage = "https://github.com/lucidrains/local-attention";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hakan-demirli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 28523b3886c2..599f9fa5d6fd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7569,6 +7569,8 @@ self: super: with self; {
 
   localimport = callPackage ../development/python-modules/localimport { };
 
+  local-attention = callPackage ../development/python-modules/local-attention { };
+
   localstack = callPackage ../development/python-modules/localstack { };
 
   localstack-client = callPackage ../development/python-modules/localstack-client { };

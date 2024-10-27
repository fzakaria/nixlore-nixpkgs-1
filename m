From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.einx: init at 0.3.0
Date: Sun, 27 Oct 2024 12:12:45 +0000
Message-ID: <351638.patch.8f369ce873ea@nixpkgs.nixlore.dev>
In-Reply-To: <351638@nixpkgs.nixlore.dev>
References: <351638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351638/commits/8f369ce873ea62a1bb75364f119881e03728e462
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/einx/default.nix           | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/einx/default.nix

diff --git a/pkgs/development/python-modules/einx/default.nix b/pkgs/development/python-modules/einx/default.nix
new file mode 100644
index 000000000000..0f181b5051aa
--- /dev/null
+++ b/pkgs/development/python-modules/einx/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  numpy,
+  sympy,
+  frozendict,
+}:
+
+buildPythonPackage rec {
+  pname = "einx";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fferflo";
+    repo = "einx";
+    rev = "v${version}";
+    hash = "sha256-lbcf47h1tW1fj94NLG4iJPEs6ziGPkcX1Q+wn59PvS8=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    numpy
+    sympy
+    frozendict
+  ];
+
+  pythonImportsCheck = [
+    "einx"
+  ];
+
+  meta = {
+    description = "Universal Tensor Operations in Einstein-Inspired Notation for Python";
+    homepage = "https://github.com/fferflo/einx";
+    changelog = "https://github.com/fferflo/einx/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ happysalada ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a6bb02157d3b..f73aae060efe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3957,6 +3957,8 @@ self: super: with self; {
 
   einops = callPackage ../development/python-modules/einops { };
 
+  einx = callPackage ../development/python-modules/einx { };
+
   eiswarnung = callPackage ../development/python-modules/eiswarnung { };
 
   elgato = callPackage ../development/python-modules/elgato { };

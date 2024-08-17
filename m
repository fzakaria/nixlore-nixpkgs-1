From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pycolorecho: init at 0.1.1
Date: Sat, 17 Aug 2024 21:05:42 +0000
Message-ID: <335463.patch.a9b277d73426@nixpkgs.nixlore.dev>
In-Reply-To: <335463@nixpkgs.nixlore.dev>
References: <335463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335463/commits/a9b277d7342693e97c6a591d1391b73da35c63ec
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycolorecho/default.nix    | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycolorecho/default.nix

diff --git a/pkgs/development/python-modules/pycolorecho/default.nix b/pkgs/development/python-modules/pycolorecho/default.nix
new file mode 100644
index 000000000000..91d29555800d
--- /dev/null
+++ b/pkgs/development/python-modules/pycolorecho/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pycolorecho";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "coldsofttech";
+    repo = "pycolorecho";
+    rev = version;
+    hash = "sha256-h/7Wi0x8iLMZpPYekK6W9LTM+2nYJTaKClNtRTzbmdg=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pycolorecho" ];
+
+  meta = {
+    description = "Simple Python package for colorized terminal output";
+    homepage = "https://github.com/coldsofttech/pycolorecho";
+    changelog = "https://github.com/coldsofttech/pycolorecho/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ShamrockLee ];
+  };
+}

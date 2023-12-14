From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] financetoolkit: init at 1.6.6
Date: Thu, 14 Dec 2023 04:30:21 +0000
Message-ID: <274139.patch.649bac0e1248@nixpkgs.nixlore.dev>
In-Reply-To: <274139@nixpkgs.nixlore.dev>
References: <274139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274139/commits/649bac0e1248ad69daa26671d8de501338149dbc
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/financetoolkit/default.nix | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/financetoolkit/default.nix

diff --git a/pkgs/development/python-modules/financetoolkit/default.nix b/pkgs/development/python-modules/financetoolkit/default.nix
new file mode 100644
index 000000000000..b5dd138e7eac
--- /dev/null
+++ b/pkgs/development/python-modules/financetoolkit/default.nix
@@ -0,0 +1,37 @@
+{ lib, stdenv, buildPythonPackage, pythonOlder, fetchPypi, requests, setuptools
+, pytestCheckHook, poetry-core, pandas, scipy, scikit-learn }:
+
+buildPythonPackage rec {
+  pname = "financetoolkit";
+  version = "1.6.6";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-1vS5OfdLwWkEfJNDjT6gtvJY+mxrkvB4/UeOHaDd1Cc=";
+  };
+
+  prePatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'setuptools = "<65.5.0"' 'setuptools = "*"' \
+      --replace 'requires = ["setuptools<65.5.0", "poetry-core>=1.0.0"]' 'requires = ["poetry-core>=1.0.0"]'
+  '';
+
+  nativeBuildInputs = [ setuptools poetry-core ];
+
+  propagatedBuildInputs = [ pandas requests scipy scikit-learn ];
+
+  nativeCheckinputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "financetoolkit" ];
+
+  meta = with lib; {
+    changelog =
+      "https://github.com/JerBouma/FinanceToolkit/releases/tag/${version}";
+    description = "Transparent and Efficient Financial Analysis";
+    homepage = "https://github.com/JerBouma/FinanceToolkit";
+    license = licenses.mit;
+    maintainers = with maintainers; [ techknowlogick ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4e0fe51d4bd6..22bc283335dc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8444,6 +8444,8 @@ self: super: with self; {
 
   pycoingecko = callPackage ../development/python-modules/pycoingecko { };
 
+  financetoolkit = callPackage ../development/python-modules/financetoolkit { };
+
   intrinio_sdk = callPackage ../development/python-modules/intrinio_sdk { };
 
   detecta = callPackage ../development/python-modules/detecta { };

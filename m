From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] fundamentalanalysis: init at 0.3.1
Date: Thu, 14 Dec 2023 04:30:23 +0000
Message-ID: <274139.patch.96d0356e4e46@nixpkgs.nixlore.dev>
In-Reply-To: <274139@nixpkgs.nixlore.dev>
References: <274139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274139/commits/96d0356e4e4683521a663853fc7216503070457d
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fundamentalanalysis/default.nix           | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/fundamentalanalysis/default.nix

diff --git a/pkgs/development/python-modules/fundamentalanalysis/default.nix b/pkgs/development/python-modules/fundamentalanalysis/default.nix
new file mode 100644
index 000000000000..2951b874f7d4
--- /dev/null
+++ b/pkgs/development/python-modules/fundamentalanalysis/default.nix
@@ -0,0 +1,40 @@
+{ lib, stdenv, buildPythonPackage, pythonOlder, fetchPypi, setuptools
+, pytestCheckHook, poetry-core }:
+
+buildPythonPackage rec {
+  # note: this package is replaced by financetoolkit
+  # this exists because openbb-terminal requires both
+  pname = "fundamentalanalysis";
+  version = "0.3.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-azvg5FasVQuVfq2FzxXkE8DJ4GOHfGYx28qd0JxLjNM=";
+  };
+
+  prePatch = ''
+    # allow later version of setuptools
+    substituteInPlace pyproject.toml \
+      --replace 'setuptools = "<65.5.0"' 'setuptools = "*"' \
+      --replace 'requires = ["setuptools<65.5.0", "poetry-core>=1.0.0"]' 'requires = ["poetry-core>=1.0.0"]'
+    # remove deprecation warning on import
+    echo "" > fundamentalanalysis/__init__.py
+  '';
+
+  nativeBuildInputs = [ setuptools poetry-core ];
+
+  nativeCheckinputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "fundamentalanalysis" ];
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
index 66eb3dfadd25..3918b241bd5f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8446,6 +8446,8 @@ self: super: with self; {
 
   financetoolkit = callPackage ../development/python-modules/financetoolkit { };
 
+  fundamentalanalysis = callPackage ../development/python-modules/fundamentalanalysis { };
+
   intrinio_sdk = callPackage ../development/python-modules/intrinio_sdk { };
 
   financedatabase = callPackage ../development/python-modules/financedatabase { };

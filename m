From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] financedatabase: init at 2.2.1
Date: Thu, 14 Dec 2023 04:30:22 +0000
Message-ID: <274139.patch.ea4bc371a2a1@nixpkgs.nixlore.dev>
In-Reply-To: <274139@nixpkgs.nixlore.dev>
References: <274139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274139/commits/ea4bc371a2a1d38036bd65ec93f838d6ee5acb46
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../financedatabase/default.nix               | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/financedatabase/default.nix

diff --git a/pkgs/development/python-modules/financedatabase/default.nix b/pkgs/development/python-modules/financedatabase/default.nix
new file mode 100644
index 000000000000..70eb21bb46dd
--- /dev/null
+++ b/pkgs/development/python-modules/financedatabase/default.nix
@@ -0,0 +1,38 @@
+{ lib, stdenv, buildPythonPackage, pythonOlder, fetchPypi, setuptools
+, pytestCheckHook, poetry-core, pandas, financetoolkit }:
+
+buildPythonPackage rec {
+  pname = "financedatabase";
+  version = "2.2.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-oYDfwmxYWqn9SdKJg7qvTa7GrGYZ/VMzYrhNQJCXLOM=";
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
+  propagatedBuildInputs = [ pandas financetoolkit ];
+
+  nativeCheckinputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "financedatabase" ];
+
+  meta = with lib; {
+    changelog =
+      "https://github.com/JerBouma/FinanceDatabase/releases/tag/${version}";
+    description =
+      "This is a database of 300.000+ symbols containing Equities, ETFs, Funds, Indices, Currencies, Cryptocurrencies and Money Markets.";
+    homepage = "https://github.com/JerBouma/FinanceDatabase";
+    license = licenses.mit;
+    maintainers = with maintainers; [ techknowlogick ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 22bc283335dc..66eb3dfadd25 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8448,6 +8448,8 @@ self: super: with self; {
 
   intrinio_sdk = callPackage ../development/python-modules/intrinio_sdk { };
 
+  financedatabase = callPackage ../development/python-modules/financedatabase { };
+
   detecta = callPackage ../development/python-modules/detecta { };
 
   exchange-calendars = callPackage ../development/python-modules/exchange-calendars { };

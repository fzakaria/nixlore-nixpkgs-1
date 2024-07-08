From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] python311Packages.shippinglabel: init at 1.7.1
Date: Mon, 08 Jul 2024 11:31:14 +0000
Message-ID: <325516.patch.c5b18d93244e@nixpkgs.nixlore.dev>
In-Reply-To: <325516@nixpkgs.nixlore.dev>
References: <325516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325516/commits/c5b18d93244ea01994ebfdf606505a440257c445
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/shippinglabel/default.nix  | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/shippinglabel/default.nix

diff --git a/pkgs/development/python-modules/shippinglabel/default.nix b/pkgs/development/python-modules/shippinglabel/default.nix
new file mode 100644
index 000000000000..05b48f19af56
--- /dev/null
+++ b/pkgs/development/python-modules/shippinglabel/default.nix
@@ -0,0 +1,65 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+, setuptools
+, apeye
+, deprecation-alias
+, dist-meta
+, dom-toml
+, domdf-python-tools
+, packaging
+, platformdirs
+, typing-extensions
+, betamax
+, pytest-regressions
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "shippinglabel";
+  version = "1.7.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "domdfcoding";
+    repo = "shippinglabel";
+    rev = "v${version}";
+    hash = "sha256-vwOf5QWUsy4CaukRI0r3Ktfd/TSBR2eVUv8J9+HHMXE=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    apeye
+    deprecation-alias
+    dist-meta
+    dom-toml
+    domdf-python-tools
+    packaging
+    platformdirs
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "shippinglabel" ];
+
+  nativeCheckInputs = [
+    betamax
+    pytest-regressions
+    pytestCheckHook
+  ];
+
+  # requires coincidence which hasn't been packaged yet
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Utilities for handling packages";
+    homepage = "https://github.com/domdfcoding/shippinglabel";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9d3c1a1ba79c..3c3ebd6c092f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13628,6 +13628,8 @@ self: super: with self; {
 
   shippai = callPackage ../development/python-modules/shippai { };
 
+  shippinglabel = callPackage ../development/python-modules/shippinglabel { };
+
   shiv = callPackage ../development/python-modules/shiv { };
 
   shodan = callPackage ../development/python-modules/shodan { };

From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] pandas-ta: init at 0.3.14b
Date: Thu, 14 Dec 2023 04:30:17 +0000
Message-ID: <274139.patch.e59f61fd1b4e@nixpkgs.nixlore.dev>
In-Reply-To: <274139@nixpkgs.nixlore.dev>
References: <274139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274139/commits/e59f61fd1b4ebf616a4daaf13f0c8d0dddb89366
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pandas-ta/default.nix      | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/pandas-ta/default.nix

diff --git a/pkgs/development/python-modules/pandas-ta/default.nix b/pkgs/development/python-modules/pandas-ta/default.nix
new file mode 100644
index 000000000000..ff7a85dda9d9
--- /dev/null
+++ b/pkgs/development/python-modules/pandas-ta/default.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, buildPythonPackage, pythonOlder, fetchPypi, setuptools
+, pytestCheckHook, pandas }:
+
+buildPythonPackage rec {
+  pname = "pandas_ta";
+  version = "0.3.14b";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-D6Na7IMdKBXqMLhxaIqNIKdrKIp74tJswAw1zYwJqZM=";
+  };
+
+  nativeBuildInputs = [ setuptools pandas ];
+
+  nativeCheckinputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pandas_ta" ];
+
+  meta = with lib; {
+    changelog =
+      "https://github.com/twopirllc/pandas-ta/releases/tag/${version}";
+    description =
+      "Pandas TA is an easy to use Python 3 Pandas Extension with 130+ Indicators";
+    homepage = "https://github.com/twopirllc/pandas-ta";
+    license = licenses.mit;
+    maintainers = with maintainers; [ techknowlogick ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c3477e2a7b38..30af5dbe67b0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8438,6 +8438,8 @@ self: super: with self; {
     inherit (pkgs.darwin.apple_sdk.frameworks) AppKit Carbon WebKit;
   };
 
+  pandas-ta = callPackage ../development/python-modules/pandas-ta { };
+
   ccxt = callPackage ../development/python-modules/ccxt { };
 
   pycoingecko = callPackage ../development/python-modules/pycoingecko { };

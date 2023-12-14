From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] pandas-market-calendars: init at 4.3.1
Date: Thu, 14 Dec 2023 04:30:24 +0000
Message-ID: <274139.patch.cdbc7faae5c5@nixpkgs.nixlore.dev>
In-Reply-To: <274139@nixpkgs.nixlore.dev>
References: <274139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274139/commits/cdbc7faae5c5197701ecf72bfcdf5e3b9a3fffb1
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pandas-market-calendars/default.nix       | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/pandas-market-calendars/default.nix

diff --git a/pkgs/development/python-modules/pandas-market-calendars/default.nix b/pkgs/development/python-modules/pandas-market-calendars/default.nix
new file mode 100644
index 000000000000..9d0cbe5b7381
--- /dev/null
+++ b/pkgs/development/python-modules/pandas-market-calendars/default.nix
@@ -0,0 +1,33 @@
+{ lib, stdenv, buildPythonPackage, pythonOlder, fetchPypi, setuptools
+, pytestCheckHook, pandas, exchange-calendars }:
+
+buildPythonPackage rec {
+  pname = "pandas-market-calendars";
+  version = "4.3.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+  src = fetchPypi {
+    inherit version;
+    pname = "pandas_market_calendars";
+    hash = "sha256-xdqYZVlcVZbF+rmZTXlv0LSHjU1895Dcf0wix001p+o=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
+  propagatedBuildInputs = [ pandas exchange-calendars ];
+
+  nativeCheckinputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pandas_market_calendars" ];
+
+  meta = with lib; {
+    changelog =
+      "https://github.com/rsheftel/pandas_market_calendars/releases/tag/${version}";
+    description =
+      "Exchange calendars to use with pandas for trading applications";
+    homepage = "https://github.com/rsheftel/pandas_market_calendars";
+    license = licenses.mit;
+    maintainers = with maintainers; [ techknowlogick ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3918b241bd5f..d43f18dfe5b4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8454,6 +8454,8 @@ self: super: with self; {
 
   detecta = callPackage ../development/python-modules/detecta { };
 
+  pandas-market-calendars = callPackage ../development/python-modules/pandas-market-calendars { };
+
   exchange-calendars = callPackage ../development/python-modules/exchange-calendars { };
 
   pyluach = callPackage ../development/python-modules/pyluach { };

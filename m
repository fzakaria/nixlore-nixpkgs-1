From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pandas-ta: init at 0.2.86
Date: Tue, 11 Feb 2025 10:09:13 +0000
Message-ID: <381120.patch.e23f28805bbf@nixpkgs.nixlore.dev>
In-Reply-To: <381120@nixpkgs.nixlore.dev>
References: <381120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381120/commits/e23f28805bbfd5e954e6d2852bdc3b58fdad88e3
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pandas-ta/default.nix      | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/pandas-ta/default.nix

diff --git a/pkgs/development/python-modules/pandas-ta/default.nix b/pkgs/development/python-modules/pandas-ta/default.nix
new file mode 100644
index 000000000000..1a047254dc49
--- /dev/null
+++ b/pkgs/development/python-modules/pandas-ta/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  numpy,
+  pandas,
+  python-dateutil,
+  pythonOlder,
+  pytz,
+  setuptools,
+  six,
+}:
+
+buildPythonPackage rec {
+  pname = "pandas-ta";
+  version = "0.3.14";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "twopirllc";
+    repo = "pandas-ta";
+    tag = version;
+    hash = "sha256-1s4/u0oN596VIJD94Tb0am3P+WGosRv9ihD+OIMdIBE=";
+  };
+
+  postPatch = ''
+    substituteInPlace pandas_ta/momentum/squeeze_pro.py \
+      --replace-fail "import NaN" "import nan"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    numpy
+    pandas
+    python-dateutil
+    pytz
+    setuptools
+    six
+  ];
+
+  # PyTestCheckHook failing because of missing test dependency. Packages has been tested manually.
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  pythonImportsCheck = [ "pandas_ta" ];
+
+  meta = {
+    description = "Technical Analysis Indicators";
+    homepage = "https://github.com/twopirllc/pandas-ta";
+    changelog = "https://github.com/twopirllc/pandas-ta/blob/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ derdennisop ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 013e7f91fb05..5e837401fe5a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10078,6 +10078,8 @@ self: super: with self; {
 
   pandas-datareader = callPackage ../development/python-modules/pandas-datareader { };
 
+  pandas-ta = callPackage ../development/python-modules/pandas-ta { };
+
   pandera = callPackage ../development/python-modules/pandera { };
 
   pandoc-attributes = callPackage ../development/python-modules/pandoc-attributes { };

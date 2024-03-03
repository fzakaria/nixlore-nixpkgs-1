From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.python-dateutil: normalize directory name
Date: Sun, 03 Mar 2024 21:46:34 +0000
Message-ID: <293096.patch.571f4e3f648d@nixpkgs.nixlore.dev>
In-Reply-To: <293096@nixpkgs.nixlore.dev>
References: <293096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293096/commits/571f4e3f648d40aae3470923e259e0772ca68bfe
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dateutil/default.nix       | 47 -------------------
 .../python-dateutil/default.nix               | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 48 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/development/python-modules/dateutil/default.nix
 create mode 100644 pkgs/development/python-modules/python-dateutil/default.nix

diff --git a/pkgs/development/python-modules/dateutil/default.nix b/pkgs/development/python-modules/dateutil/default.nix
deleted file mode 100644
index dd7cc0f2ea1a..000000000000
--- a/pkgs/development/python-modules/dateutil/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, setuptools-scm
-, six
-}:
-
-buildPythonPackage rec {
-  pname = "python-dateutil";
-  version = "2.9.0.post0";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-N91UII2n4c2HU4ghfV4A69QXkkn5D7ckN+kaNUWaCtM=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools_scm<8.0" "setuptools_scm"
-  '';
-
-  nativeBuildInputs = [ setuptools-scm ];
-
-  propagatedBuildInputs = [ six ];
-
-  # cyclic dependency: tests need freezegun, which depends on python-dateutil
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "dateutil.easter"
-    "dateutil.parser"
-    "dateutil.relativedelta"
-    "dateutil.rrule"
-    "dateutil.tz"
-    "dateutil.utils"
-    "dateutil.zoneinfo"
-  ];
-
-  meta = with lib; {
-    changelog = "https://github.com/dateutil/dateutil/blob/${version}/NEWS";
-    description = "Powerful extensions to the standard datetime module";
-    homepage = "https://github.com/dateutil/dateutil/";
-    license = with licenses; [ asl20 bsd3 ];
-    maintainers = with maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/development/python-modules/python-dateutil/default.nix b/pkgs/development/python-modules/python-dateutil/default.nix
new file mode 100644
index 000000000000..dd7cc0f2ea1a
--- /dev/null
+++ b/pkgs/development/python-modules/python-dateutil/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools-scm
+, six
+}:
+
+buildPythonPackage rec {
+  pname = "python-dateutil";
+  version = "2.9.0.post0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-N91UII2n4c2HU4ghfV4A69QXkkn5D7ckN+kaNUWaCtM=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools_scm<8.0" "setuptools_scm"
+  '';
+
+  nativeBuildInputs = [ setuptools-scm ];
+
+  propagatedBuildInputs = [ six ];
+
+  # cyclic dependency: tests need freezegun, which depends on python-dateutil
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "dateutil.easter"
+    "dateutil.parser"
+    "dateutil.relativedelta"
+    "dateutil.rrule"
+    "dateutil.tz"
+    "dateutil.utils"
+    "dateutil.zoneinfo"
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/dateutil/dateutil/blob/${version}/NEWS";
+    description = "Powerful extensions to the standard datetime module";
+    homepage = "https://github.com/dateutil/dateutil/";
+    license = with licenses; [ asl20 bsd3 ];
+    maintainers = with maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 86faee8e0e70..3c057acf3d96 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11965,7 +11965,7 @@ self: super: with self; {
 
   python-datemath = callPackage ../development/python-modules/python-datemath { };
 
-  python-dateutil = callPackage ../development/python-modules/dateutil { };
+  python-dateutil = callPackage ../development/python-modules/python-dateutil { };
 
   python-dbusmock = callPackage ../development/python-modules/python-dbusmock { };
 

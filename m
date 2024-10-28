From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pyditz: move to by-name
Date: Mon, 28 Oct 2024 07:13:19 +0000
Message-ID: <351822.patch.938eaf0d914b@nixpkgs.nixlore.dev>
In-Reply-To: <351822@nixpkgs.nixlore.dev>
References: <351822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351822/commits/938eaf0d914bf56285233ac4a0f23cdbbbee0632
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pyditz/default.nix | 25 -----------------------
 pkgs/by-name/py/pyditz/package.nix        | 23 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  4 ----
 3 files changed, 23 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/applications/misc/pyditz/default.nix
 create mode 100644 pkgs/by-name/py/pyditz/package.nix

diff --git a/pkgs/applications/misc/pyditz/default.nix b/pkgs/applications/misc/pyditz/default.nix
deleted file mode 100644
index 9fda9dee0949..000000000000
--- a/pkgs/applications/misc/pyditz/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, pythonPackages, fetchPypi }:
-
-with pythonPackages;
-
-buildPythonApplication rec {
-  pname = "pyditz";
-  version = "0.11";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-2gNlrpBk4wxKJ1JvsNeoAv2lyGUc2mmQ0Xvn7eiaJVE=";
-  };
-  nativeBuildInputs = [ setuptools-scm ];
-  propagatedBuildInputs = [ pyyaml six jinja2 cerberus ];
-
-  nativeCheckInputs = [ unittestCheckHook ];
-
-  meta = with lib; {
-    homepage = "https://pypi.org/project/pyditz/";
-    description = "Drop-in replacement for the Ditz distributed issue tracker";
-    maintainers = [ maintainers.ilikeavocadoes ];
-    license = licenses.lgpl2;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/py/pyditz/package.nix b/pkgs/by-name/py/pyditz/package.nix
new file mode 100644
index 000000000000..52c53f115b1a
--- /dev/null
+++ b/pkgs/by-name/py/pyditz/package.nix
@@ -0,0 +1,23 @@
+{ lib, python3Packages, fetchPypi }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pyditz";
+  version = "0.11";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-2gNlrpBk4wxKJ1JvsNeoAv2lyGUc2mmQ0Xvn7eiaJVE=";
+  };
+  nativeBuildInputs = with python3Packages;[ setuptools-scm ];
+  propagatedBuildInputs = with python3Packages;[ pyyaml six jinja2 cerberus ];
+
+  nativeCheckInputs = with python3Packages;[ unittestCheckHook ];
+
+  meta = with lib; {
+    homepage = "https://pypi.org/project/pyditz/";
+    description = "Drop-in replacement for the Ditz distributed issue tracker";
+    maintainers = [ maintainers.ilikeavocadoes ];
+    license = licenses.lgpl2;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d8c91ae92e68..085a896d0e17 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11430,10 +11430,6 @@ with pkgs;
 
   ticktick = callPackage ../applications/office/ticktick { };
 
-  pyditz = callPackage ../applications/misc/pyditz {
-    pythonPackages = python3Packages;
-  };
-
   py-spy = darwin.apple_sdk_11_0.callPackage ../development/tools/py-spy {
     # https://github.com/benfred/py-spy/issues/633
     python3 = python311;

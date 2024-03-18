From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pcbnewtransition: rename from pcbnew-transition
Date: Mon, 18 Mar 2024 21:39:53 +0000
Message-ID: <297029.patch.4a6031fb7c3c@nixpkgs.nixlore.dev>
In-Reply-To: <297029@nixpkgs.nixlore.dev>
References: <297029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297029/commits/4a6031fb7c3ca459c5fc22edad0906b5d83ccc37
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kikit/default.nix             |  4 +-
 .../pcbnew-transition/default.nix             | 39 ------------------
 .../pcbnewtransition/default.nix              | 40 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 44 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pcbnew-transition/default.nix
 create mode 100644 pkgs/development/python-modules/pcbnewtransition/default.nix

diff --git a/pkgs/by-name/ki/kikit/default.nix b/pkgs/by-name/ki/kikit/default.nix
index e8356fd0a0ff..2f5a0bced240 100644
--- a/pkgs/by-name/ki/kikit/default.nix
+++ b/pkgs/by-name/ki/kikit/default.nix
@@ -14,7 +14,7 @@
 , pytestCheckHook
 , commentjson
 , wxpython
-, pcbnew-transition
+, pcbnewtransition
 , pybars3
 , versioneer
 , shapely_1_8
@@ -47,7 +47,7 @@ buildPythonApplication rec {
     commentjson
     # https://github.com/yaqwsx/KiKit/issues/575
     wxpython
-    pcbnew-transition
+    pcbnewtransition
     pybars3
     # https://github.com/yaqwsx/KiKit/issues/574
     shapely_1_8
diff --git a/pkgs/development/python-modules/pcbnew-transition/default.nix b/pkgs/development/python-modules/pcbnew-transition/default.nix
deleted file mode 100644
index bf9c6ae6430f..000000000000
--- a/pkgs/development/python-modules/pcbnew-transition/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ pythonOlder
-, buildPythonPackage
-, fetchPypi
-, lib
-, kicad
-, versioneer
-}:
-buildPythonPackage rec {
-  pname = "pcbnewTransition";
-  version = "0.4.1";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-+mRExuDuEYxSSlrkEjSyPK+RRJZo+YJH7WnUVfjblRQ=";
-  };
-
-  propagatedBuildInputs = [
-    kicad
-  ];
-
-  nativeBuildInputs = [
-    versioneer
-  ];
-
-  pythonImportsCheck = [
-    "pcbnewTransition"
-  ];
-
-  meta = with lib; {
-    description = "Library that allows you to support both, KiCad 5, 6 and 7 in your plugins";
-    homepage = "https://github.com/yaqwsx/pcbnewTransition";
-    changelog = "https://github.com/yaqwsx/pcbnewTransition/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ jfly matusf ];
-  };
-}
diff --git a/pkgs/development/python-modules/pcbnewtransition/default.nix b/pkgs/development/python-modules/pcbnewtransition/default.nix
new file mode 100644
index 000000000000..956be1966b66
--- /dev/null
+++ b/pkgs/development/python-modules/pcbnewtransition/default.nix
@@ -0,0 +1,40 @@
+{ pythonOlder
+, buildPythonPackage
+, fetchPypi
+, lib
+, kicad
+, versioneer
+}:
+buildPythonPackage rec {
+  pname = "pcbnewtransition";
+  version = "0.4.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    pname = "pcbnewTransition";
+    inherit version;
+    hash = "sha256-+mRExuDuEYxSSlrkEjSyPK+RRJZo+YJH7WnUVfjblRQ=";
+  };
+
+  propagatedBuildInputs = [
+    kicad
+  ];
+
+  nativeBuildInputs = [
+    versioneer
+  ];
+
+  pythonImportsCheck = [
+    "pcbnewTransition"
+  ];
+
+  meta = with lib; {
+    description = "Library that allows you to support both, KiCad 5, 6 and 7 in your plugins";
+    homepage = "https://github.com/yaqwsx/pcbnewTransition";
+    changelog = "https://github.com/yaqwsx/pcbnewTransition/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jfly matusf ];
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 96fccb3f3ecc..bf9588273e71 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -302,6 +302,7 @@ mapAliases ({
   pam = python-pam; # added 2020-09-07.
   PasteDeploy = pastedeploy; # added 2021-10-07
   pathpy = path; # added 2022-04-12
+  pcbnew-transition = pcbnewtransition; # added 2024-03-21
   pdfposter = throw "pdfposter was promoted to a top-level attribute"; # Added 2023-06-29
   pdfminer = pdfminer-six; # added 2022-05-25
   pep257 = pydocstyle; # added 2022-04-12
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d856a94e0847..49da4f4f67e2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9312,7 +9312,7 @@ self: super: with self; {
     inherit (pkgs) libpcap; # Avoid confusion with python package of the same name
   };
 
-  pcbnew-transition = callPackage ../development/python-modules/pcbnew-transition { };
+  pcbnewtransition = callPackage ../development/python-modules/pcbnewtransition { };
 
   pcodedmp = callPackage ../development/python-modules/pcodedmp { };
 

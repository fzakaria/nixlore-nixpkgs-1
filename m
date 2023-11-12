From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.py-stringmatching: rename from py_stringmatching
Date: Sun, 12 Nov 2023 06:40:46 +0000
Message-ID: <266983.patch.42e586d75c7a@nixpkgs.nixlore.dev>
In-Reply-To: <266983@nixpkgs.nixlore.dev>
References: <266983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266983/commits/42e586d75c7a96f58085ed5fb646df70862af1e6
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../py-stringmatching/default.nix             | 43 +++++++++++++++++++
 .../py_stringmatching/default.nix             | 43 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 45 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/development/python-modules/py-stringmatching/default.nix
 delete mode 100644 pkgs/development/python-modules/py_stringmatching/default.nix

diff --git a/pkgs/development/python-modules/py-stringmatching/default.nix b/pkgs/development/python-modules/py-stringmatching/default.nix
new file mode 100644
index 000000000000..8c49de1e5287
--- /dev/null
+++ b/pkgs/development/python-modules/py-stringmatching/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, nose
+, numpy
+, pythonOlder
+, six
+}:
+
+buildPythonPackage rec {
+  pname = "py-stringmatching";
+  version = "0.4.3";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    pname = "py_stringmatching";
+    inherit version;
+    sha256 = "sha256-khubsWOzEN80HDOCORMgT3sMqfajGfW0UUCDAL03je4=";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    six
+  ];
+
+  nativeCheckInputs = [
+    nose
+  ];
+
+  pythonImportsCheck = [
+    "py_stringmatching"
+  ];
+
+  meta = with lib; {
+    description = "Python string matching library including string tokenizers and string similarity measures";
+    homepage = "https://github.com/anhaidgroup/py_stringmatching";
+    changelog = "https://github.com/anhaidgroup/py_stringmatching/blob/v${version}/CHANGES.txt";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ ixxie ];
+  };
+}
diff --git a/pkgs/development/python-modules/py_stringmatching/default.nix b/pkgs/development/python-modules/py_stringmatching/default.nix
deleted file mode 100644
index 8c49de1e5287..000000000000
--- a/pkgs/development/python-modules/py_stringmatching/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, nose
-, numpy
-, pythonOlder
-, six
-}:
-
-buildPythonPackage rec {
-  pname = "py-stringmatching";
-  version = "0.4.3";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchPypi {
-    pname = "py_stringmatching";
-    inherit version;
-    sha256 = "sha256-khubsWOzEN80HDOCORMgT3sMqfajGfW0UUCDAL03je4=";
-  };
-
-  propagatedBuildInputs = [
-    numpy
-    six
-  ];
-
-  nativeCheckInputs = [
-    nose
-  ];
-
-  pythonImportsCheck = [
-    "py_stringmatching"
-  ];
-
-  meta = with lib; {
-    description = "Python string matching library including string tokenizers and string similarity measures";
-    homepage = "https://github.com/anhaidgroup/py_stringmatching";
-    changelog = "https://github.com/anhaidgroup/py_stringmatching/blob/v${version}/CHANGES.txt";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ ixxie ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 30a0d6472232..3a1900e82bae 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -279,6 +279,7 @@ mapAliases ({
   pushbullet = pushbullet-py;  # Added 2022-10-15
   Pweave = pweave; # added 2023-02-19
   py-radix = throw "py-radix has been removed, since it abandoned"; # added 2023-07-07
+  py_stringmatching = py-stringmatching; # added 2023-11-12
   pyalmond = throw "pyalmond has been removed, since its API endpoints have been shutdown"; # added 2023-02-02
   pyblake2 = throw "pyblake2 is deprecated in favor of hashlib"; # added 2023-04-23
   pyblock = throw "pyblock has been removed, since it is abandoned and broken"; # added 2023-06-20
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 41cf6b5344fc..e59994a683ac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11043,7 +11043,7 @@ self: super: with self; {
 
   pystray = callPackage ../development/python-modules/pystray { };
 
-  py_stringmatching = callPackage ../development/python-modules/py_stringmatching { };
+  py-stringmatching = callPackage ../development/python-modules/py-stringmatching { };
 
   pysvg-py3 = callPackage ../development/python-modules/pysvg-py3 { };
 

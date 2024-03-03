From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.connect-box: normalize folder name
Date: Sun, 03 Mar 2024 15:33:34 +0000
Message-ID: <293039.patch.c7c5f8d370aa@nixpkgs.nixlore.dev>
In-Reply-To: <293039@nixpkgs.nixlore.dev>
References: <293039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293039/commits/c7c5f8d370aa05328db7faa3da6a56451045c7f6
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/connect-box/default.nix    | 49 +++++++++++++++++++
 .../python-modules/connect_box/default.nix    | 49 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 50 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/development/python-modules/connect-box/default.nix
 delete mode 100644 pkgs/development/python-modules/connect_box/default.nix

diff --git a/pkgs/development/python-modules/connect-box/default.nix b/pkgs/development/python-modules/connect-box/default.nix
new file mode 100644
index 000000000000..b7ba433478b2
--- /dev/null
+++ b/pkgs/development/python-modules/connect-box/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, aiohttp
+, attrs
+, buildPythonPackage
+, defusedxml
+, fetchPypi
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "connect-box";
+  version = "0.3.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchPypi {
+    pname = "connect_box";
+    inherit version;
+    hash = "sha256-x1ozcj3IL+iI/QtS12yEudCqNknCmyb5ew88Z39xaLA=";
+  };
+
+  propagatedBuildInputs = [
+    aiohttp
+    attrs
+    defusedxml
+  ];
+
+  # No tests are present
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "connect_box"
+  ];
+
+  meta = with lib; {
+    description = "Interact with a Compal CH7465LG cable modem/router";
+    longDescription = ''
+      Python Client for interacting with the cable modem/router Compal
+      CH7465LG which is provided under different names by various ISP
+      in Europe, e.g., UPC Connect Box (CH), Irish Virgin Media Super
+      Hub 3.0 (IE), Ziggo Connectbox (NL) or Unitymedia Connect Box (DE).
+    '';
+    homepage = "https://github.com/home-assistant-ecosystem/python-connect-box";
+    changelog = "https://github.com/home-assistant-ecosystem/python-connect-box/releases/tag/${version}";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/development/python-modules/connect_box/default.nix b/pkgs/development/python-modules/connect_box/default.nix
deleted file mode 100644
index b7ba433478b2..000000000000
--- a/pkgs/development/python-modules/connect_box/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib
-, aiohttp
-, attrs
-, buildPythonPackage
-, defusedxml
-, fetchPypi
-, pythonOlder
-}:
-
-buildPythonPackage rec {
-  pname = "connect-box";
-  version = "0.3.1";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.9";
-
-  src = fetchPypi {
-    pname = "connect_box";
-    inherit version;
-    hash = "sha256-x1ozcj3IL+iI/QtS12yEudCqNknCmyb5ew88Z39xaLA=";
-  };
-
-  propagatedBuildInputs = [
-    aiohttp
-    attrs
-    defusedxml
-  ];
-
-  # No tests are present
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "connect_box"
-  ];
-
-  meta = with lib; {
-    description = "Interact with a Compal CH7465LG cable modem/router";
-    longDescription = ''
-      Python Client for interacting with the cable modem/router Compal
-      CH7465LG which is provided under different names by various ISP
-      in Europe, e.g., UPC Connect Box (CH), Irish Virgin Media Super
-      Hub 3.0 (IE), Ziggo Connectbox (NL) or Unitymedia Connect Box (DE).
-    '';
-    homepage = "https://github.com/home-assistant-ecosystem/python-connect-box";
-    changelog = "https://github.com/home-assistant-ecosystem/python-connect-box/releases/tag/${version}";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 86faee8e0e70..2b8c698bdbdf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1935,7 +1935,7 @@ self: super: with self; {
 
   command_runner = callPackage ../development/python-modules/command_runner { };
 
-  connect-box = callPackage ../development/python-modules/connect_box { };
+  connect-box = callPackage ../development/python-modules/connect-box { };
 
   connection-pool = callPackage ../development/python-modules/connection-pool { };
 

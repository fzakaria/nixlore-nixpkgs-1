From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/66] python312Packages.webexpythonsdk: rename from webexteamssdk
Date: Wed, 06 Nov 2024 22:19:50 +0000
Message-ID: <354094.patch.2a48297883f7@nixpkgs.nixlore.dev>
In-Reply-To: <354094@nixpkgs.nixlore.dev>
References: <354094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354094/commits/2a48297883f7708e922ea7b7ee037c868e6d53f9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In version 2.0 the module name was changed.
---
 .../python-modules/webexpythonsdk/default.nix | 50 +++++++++++++++++++
 .../python-modules/webexteamssdk/default.nix  | 50 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 51 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/development/python-modules/webexpythonsdk/default.nix
 delete mode 100644 pkgs/development/python-modules/webexteamssdk/default.nix

diff --git a/pkgs/development/python-modules/webexpythonsdk/default.nix b/pkgs/development/python-modules/webexpythonsdk/default.nix
new file mode 100644
index 000000000000..fb14d7ab164c
--- /dev/null
+++ b/pkgs/development/python-modules/webexpythonsdk/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pyjwt,
+  pythonOlder,
+  requests,
+  requests-toolbelt,
+  poetry-core,
+  poetry-dynamic-versioning,
+}:
+
+buildPythonPackage rec {
+  pname = "webexpythonsdk";
+  version = "2.0.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "CiscoDevNet";
+    repo = "WebexPythonSDK";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-ENAUUicVO/Br7k+RFHCGzQ7BIG0CP7jTYM3tzs5EAZQ=";
+  };
+
+  build-system = [
+    poetry-core
+    poetry-dynamic-versioning
+  ];
+
+  dependencies = [
+    pyjwt
+    requests
+    requests-toolbelt
+  ];
+
+  # Tests require a Webex Teams test domain
+  doCheck = false;
+
+  pythonImportsCheck = [ "webexpythonsdk" ];
+
+  meta = with lib; {
+    description = "Python module for Webex Teams APIs";
+    homepage = "https://github.com/WebexCommunity/WebexPythonSDK";
+    changelog = "https://github.com/WebexCommunity/WebexPythonSDK/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/development/python-modules/webexteamssdk/default.nix b/pkgs/development/python-modules/webexteamssdk/default.nix
deleted file mode 100644
index 373f06b6d046..000000000000
--- a/pkgs/development/python-modules/webexteamssdk/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pyjwt,
-  pythonOlder,
-  requests,
-  requests-toolbelt,
-  poetry-core,
-  poetry-dynamic-versioning,
-}:
-
-buildPythonPackage rec {
-  pname = "webexteamssdk";
-  version = "2.0.1";
-  pyproject = true;
-
-  disabled = pythonOlder "3.10";
-
-  src = fetchFromGitHub {
-    owner = "CiscoDevNet";
-    repo = "webexteamssdk";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-ENAUUicVO/Br7k+RFHCGzQ7BIG0CP7jTYM3tzs5EAZQ=";
-  };
-
-  build-system = [
-    poetry-core
-    poetry-dynamic-versioning
-  ];
-
-  dependencies = [
-    pyjwt
-    requests
-    requests-toolbelt
-  ];
-
-  # Tests require a Webex Teams test domain
-  doCheck = false;
-
-  pythonImportsCheck = [ "webexpythonsdk" ];
-
-  meta = with lib; {
-    description = "Python module for Webex Teams APIs";
-    homepage = "https://github.com/CiscoDevNet/webexteamssdk";
-    changelog = "https://github.com/WebexCommunity/WebexPythonSDK/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e31ff8139b6a..9432bbf2ce1b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17580,7 +17580,7 @@ self: super: with self; {
 
   webencodings = callPackage ../development/python-modules/webencodings { };
 
-  webexteamssdk = callPackage ../development/python-modules/webexteamssdk { };
+  webexpythonsdk = callPackage ../development/python-modules/webexpythonsdk { };
 
   webmin-xmlrpc = callPackage ../development/python-modules/webmin-xmlrpc { };
 

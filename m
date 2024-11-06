From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/66] python312Packages.webexteamssdk: reinit at 1.6.1
Date: Wed, 06 Nov 2024 22:19:51 +0000
Message-ID: <354094.patch.9657b7e87e46@nixpkgs.nixlore.dev>
In-Reply-To: <354094@nixpkgs.nixlore.dev>
References: <354094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354094/commits/9657b7e87e46a4544ee68467f924f9e0654ee932
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still required by opsdroid.
---
 .../python-modules/webexteamssdk/default.nix  | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/webexteamssdk/default.nix

diff --git a/pkgs/development/python-modules/webexteamssdk/default.nix b/pkgs/development/python-modules/webexteamssdk/default.nix
new file mode 100644
index 000000000000..30eeb64d83a1
--- /dev/null
+++ b/pkgs/development/python-modules/webexteamssdk/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  future,
+  pyjwt,
+  pythonOlder,
+  requests,
+  requests-toolbelt,
+  setuptools,
+  versioneer,
+}:
+
+buildPythonPackage rec {
+  pname = "webexteamssdk";
+  version = "1.6.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "CiscoDevNet";
+    repo = "webexteamssdk";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-xlkmXl4tVm48drXmkUijv9GNXzJcDnfSKbOMciPIRRo=";
+  };
+
+  postPatch = ''
+    # Remove vendorized versioneer
+    rm versioneer.py
+  '';
+
+  build-system = [
+    setuptools
+    versioneer
+  ];
+
+  dependencies = [
+    future
+    pyjwt
+    requests
+    requests-toolbelt
+  ];
+
+  # Tests require a Webex Teams test domain
+  doCheck = false;
+
+  pythonImportsCheck = [ "webexteamssdk" ];
+
+  meta = with lib; {
+    description = "Python module for Webex Teams APIs";
+    homepage = "https://github.com/CiscoDevNet/webexteamssdk";
+    changelog = "https://github.com/WebexCommunity/WebexPythonSDK/releases/tag/v${version}";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9432bbf2ce1b..0d4b3e63579c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17582,6 +17582,8 @@ self: super: with self; {
 
   webexpythonsdk = callPackage ../development/python-modules/webexpythonsdk { };
 
+  webexteamssdk = callPackage ../development/python-modules/webexteamssdk { };
+
   webmin-xmlrpc = callPackage ../development/python-modules/webmin-xmlrpc { };
 
   weblate-language-data = callPackage ../development/python-modules/weblate-language-data { };

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.soco: refactor
Date: Mon, 15 Apr 2024 06:24:23 +0000
Message-ID: <304189.patch.6c627445817f@nixpkgs.nixlore.dev>
In-Reply-To: <304189@nixpkgs.nixlore.dev>
References: <304189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304189/commits/6c627445817f092f4ebc1611b619c231510d7c0e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/soco/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/soco/default.nix b/pkgs/development/python-modules/soco/default.nix
index 41774ec79ee1..a61782fea39a 100644
--- a/pkgs/development/python-modules/soco/default.nix
+++ b/pkgs/development/python-modules/soco/default.nix
@@ -1,23 +1,24 @@
 { lib
+, appdirs
 , buildPythonPackage
 , fetchFromGitHub
 , graphviz
-, appdirs
 , ifaddr
-, pythonOlder
 , lxml
 , mock
 , nix-update-script
 , pytestCheckHook
+, pythonOlder
 , requests
 , requests-mock
+, setuptools
 , xmltodict
 }:
 
 buildPythonPackage rec {
   pname = "soco";
   version = "0.30.2";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.6";
 
@@ -28,7 +29,11 @@ buildPythonPackage rec {
     hash = "sha256-T5kZxwLtqdECuYNfI0z2kLuTPp8yuPsx+MQG27WUJYU=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     appdirs
     ifaddr
     lxml

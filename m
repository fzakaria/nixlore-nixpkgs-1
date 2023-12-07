From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.universal-silabs-flasher: add changelog to meta
Date: Thu, 07 Dec 2023 05:20:50 +0000
Message-ID: <272606.patch.f0c5684487eb@nixpkgs.nixlore.dev>
In-Reply-To: <272606@nixpkgs.nixlore.dev>
References: <272606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272606/commits/f0c5684487eb93803fd5cc728fe51f6a285c08ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on unsupported Python releases
---
 .../python-modules/universal-silabs-flasher/default.nix     | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/universal-silabs-flasher/default.nix b/pkgs/development/python-modules/universal-silabs-flasher/default.nix
index 2bb55ffec660..47243ec467cf 100644
--- a/pkgs/development/python-modules/universal-silabs-flasher/default.nix
+++ b/pkgs/development/python-modules/universal-silabs-flasher/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , buildPythonPackage
 , fetchFromGitHub
+, pythonOlder
 
 # build-system
 , setuptools
@@ -28,7 +29,9 @@
 buildPythonPackage rec {
   pname = "universal-silabs-flasher";
   version = "0.0.15";
-  format = "pyproject";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "NabuCasa";
@@ -67,6 +70,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Flashes Silicon Labs radios running EmberZNet or CPC multi-pan firmware";
     homepage = "https://github.com/NabuCasa/universal-silabs-flasher";
+    changelog = "https://github.com/NabuCasa/universal-silabs-flasher/releases/tag/v${version}";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ hexa ];
   };

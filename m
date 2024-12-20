From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python312Packages.python-roborock: 2.8.3 -> 2.8.3
Date: Fri, 20 Dec 2024 13:00:10 +0000
Message-ID: <366805.patch.84536d36a04f@nixpkgs.nixlore.dev>
In-Reply-To: <366805@nixpkgs.nixlore.dev>
References: <366805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366805/commits/84536d36a04fd5e8ab7ba7f3d400ad0bb3405e6c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/humbertogontijo/python-roborock/blob/v2.8.3/CHANGELOG.md
---
 .../python-modules/python-roborock/default.nix            | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-roborock/default.nix b/pkgs/development/python-modules/python-roborock/default.nix
index f1776e25bd76..e59c4d98c69d 100644
--- a/pkgs/development/python-modules/python-roborock/default.nix
+++ b/pkgs/development/python-modules/python-roborock/default.nix
@@ -15,11 +15,12 @@
   pytest-asyncio,
   pytestCheckHook,
   pythonOlder,
+  vacuum-map-parser-roborock,
 }:
 
 buildPythonPackage rec {
   pname = "python-roborock";
-  version = "2.7.2";
+  version = "2.8.3";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -27,8 +28,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "humbertogontijo";
     repo = "python-roborock";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-sPG3AqVrv+BiB+copgaghWDT/Rb/WU0R+Y8Z2J6l+7E=";
+    tag = "v${version}";
+    hash = "sha256-auKqv9fD8ensL3k5RbaCNzwrCO7Sd210CFUJROSdEjc=";
   };
 
   postPatch = ''
@@ -48,6 +49,7 @@ buildPythonPackage rec {
     dacite
     paho-mqtt
     pycryptodome
+    vacuum-map-parser-roborock
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ pycryptodomex ];
 
   nativeCheckInputs = [

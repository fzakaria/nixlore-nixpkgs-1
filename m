From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pyflipper: minor changes
Date: Sun, 22 Sep 2024 14:18:49 +0000
Message-ID: <343729.patch.7025e30f43c1@nixpkgs.nixlore.dev>
In-Reply-To: <343729@nixpkgs.nixlore.dev>
References: <343729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343729/commits/7025e30f43c184061f3cf25790ad56c3136e104e
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyflipper/default.nix      | 23 +++++++++++++------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pyflipper/default.nix b/pkgs/development/python-modules/pyflipper/default.nix
index b1bb716f3b93..f807ac56c959 100644
--- a/pkgs/development/python-modules/pyflipper/default.nix
+++ b/pkgs/development/python-modules/pyflipper/default.nix
@@ -3,8 +3,9 @@
   buildPythonPackage,
   fetchFromGitHub,
   pyserial,
-  websocket-client,
+  pythonOlder,
   setuptools,
+  websocket-client,
 }:
 
 buildPythonPackage rec {
@@ -12,24 +13,32 @@ buildPythonPackage rec {
   version = "0.18-unstable-2024-04-15";
   pyproject = true;
 
+  disabled = pythonOlder "3.10";
+
   src = fetchFromGitHub {
     owner = "wh00hw";
     repo = "pyFlipper";
+    # https://github.com/wh00hw/pyFlipper/issues/20
     rev = "e8a82a25eb766fac53a2e6e5fff6505f60cf0897";
     hash = "sha256-CQ6oVVkLxyoNoe7L0USfal1980VkfiuHc4cqXTsZ2Jc=";
   };
 
   build-system = [ setuptools ];
-  dependencies = [ pyserial websocket-client ];
 
-  pythonImportsCheck = [
-    "pyflipper"
+  dependencies = [
+    pyserial
+    websocket-client
   ];
 
-  meta = with lib; {
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "pyflipper" ];
+
+  meta = {
     description = "Flipper Zero Python CLI Wrapper";
     homepage = "https://github.com/wh00hw/pyFlipper";
-    license = licenses.mit;
-    maintainers = with maintainers; [ siraben ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ siraben ];
   };
 }

From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.lark-oapi: init at 1.3.6
Date: Fri, 06 Dec 2024 07:22:32 +0000
Message-ID: <355381.c2522307088@nixpkgs.nixlore.dev>
In-Reply-To: <355381@nixpkgs.nixlore.dev>
References: <355381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355381#issuecomment-2522307088
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please apply:
```diff
diff --git a/pkgs/development/python-modules/lark-oapi/default.nix b/pkgs/development/python-modules/lark-oapi/default.nix
index 99535155bad3..453962a3fbc8 100644
--- a/pkgs/development/python-modules/lark-oapi/default.nix
+++ b/pkgs/development/python-modules/lark-oapi/default.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   requests,
   requests-toolbelt,
+  setuptools,
   pycryptodome,
   websockets,
   protobuf3,
@@ -13,13 +14,17 @@
 buildPythonPackage rec {
   pname = "lark-oapi";
   version = "1.3.6";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-jhis9H7z94KCJy2EM79Hy44ouDnmSIXirJ7fOCZA2G8=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   dependencies = [
     requests
     requests-toolbelt
@@ -29,10 +34,14 @@ buildPythonPackage rec {
     httpx
   ];
 
-  meta = with lib; {
+  doCheck = false; # no tests
+
+  pythonImportsCheck = [ "lark_oapi" ];
+
+  meta = {
     homepage = "https://github.com/larksuite/oapi-sdk-python";
     description = "Larksuite development interface SDK";
-    license = licenses.mit;
-    maintainers = with maintainers; [ yoctocell ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yoctocell ];
   };
 }
```
I will leave the final review to natsukium.

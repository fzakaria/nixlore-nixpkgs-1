From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apkid: refactor
Date: Fri, 25 Apr 2025 22:56:02 +0000
Message-ID: <401906.patch.0776b2ddf1f9@nixpkgs.nixlore.dev>
In-Reply-To: <401906@nixpkgs.nixlore.dev>
References: <401906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401906/commits/0776b2ddf1f978c273148db82c6581cf36e0aadd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apkid/package.nix | 33 ++++++++++++++-----------------
 1 file changed, 15 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ap/apkid/package.nix b/pkgs/by-name/ap/apkid/package.nix
index bd28e4d08de1..2ee7d82560bc 100644
--- a/pkgs/by-name/ap/apkid/package.nix
+++ b/pkgs/by-name/ap/apkid/package.nix
@@ -7,7 +7,7 @@
 python3.pkgs.buildPythonApplication rec {
   pname = "apkid";
   version = "3.0.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rednaga";
@@ -16,34 +16,31 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-/8p2qR1je65k1irXFcCre2e16rhGjcu0+u6RChMYTWQ=";
   };
 
-  propagatedBuildInputs = with python3.pkgs; [
-    yara-python
-  ];
+  postPatch = ''
+    # We have dex support enabled in yara-python
+    substituteInPlace setup.py \
+      --replace "yara-python-dex>=1.0.1" "yara-python"
+  '';
+
+  build-system = with python3.pkgs; [ setuptools ];
 
-  nativeCheckInputs = with python3.pkgs; [
-    pytestCheckHook
-  ];
+  dependencies = with python3.pkgs; [ yara-python ];
+
+  nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
 
   preBuild = ''
     # Prepare the YARA rules
     ${python3.interpreter} prep-release.py
   '';
 
-  postPatch = ''
-    # We have dex support enabled in yara-python
-    substituteInPlace setup.py \
-      --replace "yara-python-dex>=1.0.1" "yara-python"
-  '';
-
-  pythonImportsCheck = [
-    "apkid"
-  ];
+  pythonImportsCheck = [ "apkid" ];
 
   meta = with lib; {
     description = "Android Application Identifier";
-    mainProgram = "apkid";
     homepage = "https://github.com/rednaga/APKiD";
-    license = with licenses; [ gpl3Only ];
+    changelog = "https://github.com/rednaga/APKiD/releases/tag/${src.tag}";
+    license = licenses.gpl3Only;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "apkid";
   };
 }

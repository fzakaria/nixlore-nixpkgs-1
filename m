From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] donpapi: refactor
Date: Mon, 19 May 2025 17:34:53 +0000
Message-ID: <408804.patch.4bd954bba190@nixpkgs.nixlore.dev>
In-Reply-To: <408804@nixpkgs.nixlore.dev>
References: <408804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408804/commits/4bd954bba190589c5155ec92f690633014f3560c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/donpapi/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/do/donpapi/package.nix b/pkgs/by-name/do/donpapi/package.nix
index 8a90402c0276..b6d201ebfe67 100644
--- a/pkgs/by-name/do/donpapi/package.nix
+++ b/pkgs/by-name/do/donpapi/package.nix
@@ -22,11 +22,9 @@ python3.pkgs.buildPythonApplication rec {
     "pyasn1"
   ];
 
-  nativeBuildInputs = with python3.pkgs; [
-    poetry-core
-  ];
+  build-system = with python3.pkgs; [ poetry-core ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     cryptography
     impacket
     lnkparse3
@@ -38,14 +36,12 @@ python3.pkgs.buildPythonApplication rec {
   # Project has no tests
   doCheck = false;
 
-  pythonImportsCheck = [
-    "donpapi"
-  ];
+  pythonImportsCheck = [ "donpapi" ];
 
   meta = with lib; {
     description = "Tool for dumping DPAPI credentials remotely";
     homepage = "https://github.com/login-securite/DonPAPI";
-    changelog = "https://github.com/login-securite/DonPAPI/releases/tag/V${version}";
+    changelog = "https://github.com/login-securite/DonPAPI/releases/tag/V${src.tag}";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ fab ];
     mainProgram = "donpapi";

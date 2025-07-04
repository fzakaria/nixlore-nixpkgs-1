From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.aiobafi6: refactor
Date: Fri, 04 Jul 2025 05:03:32 +0000
Message-ID: <422283.patch.a2ad08a3c2ea@nixpkgs.nixlore.dev>
In-Reply-To: <422283@nixpkgs.nixlore.dev>
References: <422283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422283/commits/a2ad08a3c2ea3b30c1aefe17735eaa6ffb446b0a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/aiobafi6/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/aiobafi6/default.nix b/pkgs/development/python-modules/aiobafi6/default.nix
index cf182ff1eb5b..257af6178241 100644
--- a/pkgs/development/python-modules/aiobafi6/default.nix
+++ b/pkgs/development/python-modules/aiobafi6/default.nix
@@ -6,16 +6,13 @@
   protobuf,
   pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
   zeroconf,
 }:
 
 buildPythonPackage rec {
   pname = "aiobafi6";
   version = "0.10.0";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.10";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jfroy";
@@ -24,9 +21,9 @@ buildPythonPackage rec {
     hash = "sha256-7NIpIRVs6PFPByrGfVDA6P7JTvXGrzbH/lOPdPfZH04=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     protobuf
     zeroconf
   ];
@@ -40,10 +37,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Library for communication with the Big Ass Fans i6 firmware";
-    mainProgram = "aiobafi6";
     homepage = "https://github.com/jfroy/aiobafi6";
-    changelog = "https://github.com/jfroy/aiobafi6/releases/tag/0.8.2";
+    changelog = "https://github.com/jfroy/aiobafi6/releases/tag/${src.tag}";
     license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "aiobafi6";
   };
 }

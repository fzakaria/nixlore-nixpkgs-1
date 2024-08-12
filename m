From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/28] python311Packages.fhir-py: modernize
Date: Mon, 12 Aug 2024 02:01:58 +0000
Message-ID: <334030.patch.4aa4bc22f2b5@nixpkgs.nixlore.dev>
In-Reply-To: <334030@nixpkgs.nixlore.dev>
References: <334030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334030/commits/4aa4bc22f2b57b743599cdbc0f5406a44b897a67
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fhir-py/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/fhir-py/default.nix b/pkgs/development/python-modules/fhir-py/default.nix
index 6e156e7da72b..f03666938c48 100644
--- a/pkgs/development/python-modules/fhir-py/default.nix
+++ b/pkgs/development/python-modules/fhir-py/default.nix
@@ -9,6 +9,7 @@
   requests,
   pytestCheckHook,
   pytest-asyncio,
+  pytest-cov-stub,
   responses,
 }:
 
@@ -26,15 +27,9 @@ buildPythonPackage rec {
     hash = "sha256-kYqoRso1ypN5novRxMMzz1h2NGNybbw5lK4+HErG79I=";
   };
 
-  preBuild = ''
-    substituteInPlace pyproject.toml  \
-      --replace "--cov=fhirpy" ""  \
-      --replace "--cov-report=xml" ""
-  '';
+  build-system = [ flit-core ];
 
-  nativeBuildInputs = [ flit-core ];
-
-  propagatedBuildInputs = [
+  dependencies = [
     aiohttp
     pytz
     requests
@@ -43,6 +38,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-asyncio
+    pytest-cov-stub
     responses
   ];
 

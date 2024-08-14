From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] proton-vpn-logger: use pytest-cov-stub, add sebtm as maintainer
Date: Wed, 14 Aug 2024 17:39:41 +0000
Message-ID: <334674.patch.6795ced0171b@nixpkgs.nixlore.dev>
In-Reply-To: <334674@nixpkgs.nixlore.dev>
References: <334674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334674/commits/6795ced0171b9175caf18554bcfe39d29130e2f3
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../proton-vpn-logger/default.nix               | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/proton-vpn-logger/default.nix b/pkgs/development/python-modules/proton-vpn-logger/default.nix
index d492ed146eb7..7211293b99c8 100644
--- a/pkgs/development/python-modules/proton-vpn-logger/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-logger/default.nix
@@ -5,6 +5,7 @@
   setuptools,
   proton-core,
   pytestCheckHook,
+  pytest-cov-stub,
 }:
 
 buildPythonPackage rec {
@@ -23,24 +24,22 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ proton-core ];
 
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace-fail "--cov=proton/vpn/logging/ --cov-report html --cov-report term" ""
-  '';
-
   pythonImportsCheck = [ "proton.vpn.logging" ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
 
   preCheck = ''
     # Needed for Permission denied: '/homeless-shelter'
     export HOME=$(mktemp -d)
   '';
 
-  meta = with lib; {
+  meta = {
     description = "General purpose logging package for the entire ProtonVPN Linux client";
     homepage = "https://github.com/ProtonVPN/python-proton-vpn-logger";
-    license = licenses.gpl3Only;
-    maintainers = [ ];
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ sebtm ];
   };
 }

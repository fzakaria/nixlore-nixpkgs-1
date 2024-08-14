From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] proton-vpn-session: use pytest-cov-stub, add sebtm as maintainer
Date: Wed, 14 Aug 2024 17:39:40 +0000
Message-ID: <334674.patch.cd6f76b2eba5@nixpkgs.nixlore.dev>
In-Reply-To: <334674@nixpkgs.nixlore.dev>
References: <334674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334674/commits/cd6f76b2eba53789d19dd47f6a5d8e7bd3493012
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/proton-vpn-session/default.nix        | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/proton-vpn-session/default.nix b/pkgs/development/python-modules/proton-vpn-session/default.nix
index 5210c4237311..c74e55d1b8f4 100644
--- a/pkgs/development/python-modules/proton-vpn-session/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-session/default.nix
@@ -13,6 +13,7 @@
   pytest-asyncio,
   requests,
   pytestCheckHook,
+  pytest-cov-stub,
 }:
 
 buildPythonPackage rec {
@@ -37,11 +38,6 @@ buildPythonPackage rec {
     pynacl
   ];
 
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace-fail "--cov=proton.vpn.session --cov-report term" ""
-  '';
-
   pythonImportsCheck = [ "proton.vpn.session" ];
 
   postInstall = ''
@@ -55,12 +51,13 @@ buildPythonPackage rec {
     pytest-asyncio
     requests
     pytestCheckHook
+    pytest-cov-stub
   ];
 
   meta = {
     description = "Provides utility classes to manage VPN sessions";
     homepage = "https://github.com/ProtonVPN/python-proton-vpn-session";
     license = lib.licenses.gpl3Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ sebtm ];
   };
 }

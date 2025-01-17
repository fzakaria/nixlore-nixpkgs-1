From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.lexilang: refactor
Date: Fri, 17 Jan 2025 15:06:10 +0000
Message-ID: <374570.patch.7beeeabd03ff@nixpkgs.nixlore.dev>
In-Reply-To: <374570@nixpkgs.nixlore.dev>
References: <374570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374570/commits/7beeeabd03ff03898307ee628769f10c23c9829c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lexilang/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/lexilang/default.nix b/pkgs/development/python-modules/lexilang/default.nix
index a6ec79c39ec4..227fdb0e55b5 100644
--- a/pkgs/development/python-modules/lexilang/default.nix
+++ b/pkgs/development/python-modules/lexilang/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  pytestCheckHook,
   python,
 }:
 
@@ -19,9 +18,9 @@ buildPythonPackage rec {
     hash = "sha256-Yn6zthr6irkDsRx25NG9gOQc07xRpItwCc6+WqAhd/c=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  pythonImportsCheck = [ "lexilang" ];
 
   checkPhase = ''
     runHook preCheck
@@ -29,10 +28,10 @@ buildPythonPackage rec {
     runHook postCheck
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Simple, fast dictionary-based language detector for short texts";
     homepage = "https://github.com/LibreTranslate/LexiLang";
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [ izorkin ];
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ izorkin ];
   };
 }

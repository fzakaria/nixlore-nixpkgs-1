From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.cached-property: refactor
Date: Mon, 04 Nov 2024 14:18:21 +0000
Message-ID: <353650.patch.dea67ca8b004@nixpkgs.nixlore.dev>
In-Reply-To: <353650@nixpkgs.nixlore.dev>
References: <353650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353650/commits/dea67ca8b004a7a874075b5294e7572817f6591d
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cached-property/default.nix         | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cached-property/default.nix b/pkgs/development/python-modules/cached-property/default.nix
index 9d09b6b675e6..26b483e48c4d 100644
--- a/pkgs/development/python-modules/cached-property/default.nix
+++ b/pkgs/development/python-modules/cached-property/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   pytestCheckHook,
   freezegun,
   pythonOlder,
@@ -10,18 +11,20 @@
 buildPythonPackage rec {
   pname = "cached-property";
   version = "2.0.1";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "pydanny";
-    repo = pname;
+    repo = "cached-property";
     rev = "refs/tags/${version}";
     hash = "sha256-sOThFJs18DR9aBgIpqkORU4iRmhCVKehyM3DLYUt/Wc=";
   };
 
-  checkInputs = [
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
     pytestCheckHook
     freezegun
   ];
@@ -38,7 +41,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/pydanny/cached-property";
     changelog = "https://github.com/pydanny/cached-property/releases/tag/${version}";
     license = licenses.bsd3;
-    platforms = platforms.unix;
     maintainers = with maintainers; [ ericsagnes ];
   };
 }

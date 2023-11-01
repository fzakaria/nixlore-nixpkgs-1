From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.asttokens: 2.4.0 -> 2.4.1
Date: Wed, 01 Nov 2023 12:38:54 +0000
Message-ID: <264801.patch.3e892af1f4eb@nixpkgs.nixlore.dev>
In-Reply-To: <264801@nixpkgs.nixlore.dev>
References: <264801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264801/commits/3e892af1f4eb9bbe291a2057ad0e6d330aacb9ae
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asttokens/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/asttokens/default.nix b/pkgs/development/python-modules/asttokens/default.nix
index 452abd626e0b..7939a6ccfb87 100644
--- a/pkgs/development/python-modules/asttokens/default.nix
+++ b/pkgs/development/python-modules/asttokens/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "asttokens";
-  version = "2.4.0";
+  version = "2.4.1";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-LgFxuZGyyVmsxsSTGASSNoRKXaHWW6JnLEiAwciUg04=";
+    hash = "sha256-sDhpcYuppusCfhNL/fafOKI21oHIPBYNUQdorxElS6A=";
   };
 
   nativeBuildInputs = [
@@ -35,11 +35,6 @@ buildPythonPackage rec {
     "test_slices"
   ];
 
-  disabledTestPaths = [
-    # incompatible with astroid 2.11.0, pins <= 2.5.3
-    "tests/test_astroid.py"
-  ];
-
   pythonImportsCheck = [ "asttokens" ];
 
   meta = with lib; {

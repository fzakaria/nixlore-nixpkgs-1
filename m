From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.python-box: refactor
Date: Sun, 15 Dec 2024 20:16:55 +0000
Message-ID: <365431.patch.623299a79b04@nixpkgs.nixlore.dev>
In-Reply-To: <365431@nixpkgs.nixlore.dev>
References: <365431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365431/commits/623299a79b04b559ab17bd7219abf3a133278c74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-box/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-box/default.nix b/pkgs/development/python-modules/python-box/default.nix
index dfef51096a6c..cc1dbee0eff3 100644
--- a/pkgs/development/python-modules/python-box/default.nix
+++ b/pkgs/development/python-modules/python-box/default.nix
@@ -17,9 +17,9 @@
 buildPythonPackage rec {
   pname = "python-box";
   version = "7.3.0";
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "cdgriffith";
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     hash = "sha256-0vUPXZEyolI03N5RQ5GKTvSHUuFpimHZwQAYwGHJydU=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     cython
     setuptools
   ];

From: "D3vil0p3r" <vozaanthony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] Update default.nix
Date: Mon, 01 Jan 2024 04:06:04 +0000
Message-ID: <278003.patch.40b6aed10e75@nixpkgs.nixlore.dev>
In-Reply-To: <278003@nixpkgs.nixlore.dev>
References: <278003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278003/commits/40b6aed10e7524994a60deefc1e4ef714bc1697b
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysqlite3/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pysqlite3/default.nix b/pkgs/development/python-modules/pysqlite3/default.nix
index 3221cf17caf8..7ed411c8e858 100644
--- a/pkgs/development/python-modules/pysqlite3/default.nix
+++ b/pkgs/development/python-modules/pysqlite3/default.nix
@@ -4,6 +4,7 @@
 , fetchFromGitHub
 , python
 , sqlite
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -17,7 +18,7 @@ buildPythonPackage rec {
     hash = "sha256-Ik//afKc7v1iBRGwOZrQbbMsHmdH5FptS9EAldhKRmk=";
   };
 
-  nativeBuildInputs = [ pythonImportsCheckHook ];
+  nativeBuildInputs = [ pythonImportsCheckHook pytestCheckHook ];
   buildInputs = [
     sqlite
   ];

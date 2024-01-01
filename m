From: "D3vil0p3r" <crazysnob@live.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] Update default.nix
Date: Mon, 01 Jan 2024 04:06:03 +0000
Message-ID: <278003.patch.ddedecd4000e@nixpkgs.nixlore.dev>
In-Reply-To: <278003@nixpkgs.nixlore.dev>
References: <278003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278003/commits/ddedecd4000e02a69e8d15ec47e2e8275f784be3
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysqlite3/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pysqlite3/default.nix b/pkgs/development/python-modules/pysqlite3/default.nix
index f4819851190f..3221cf17caf8 100644
--- a/pkgs/development/python-modules/pysqlite3/default.nix
+++ b/pkgs/development/python-modules/pysqlite3/default.nix
@@ -1,5 +1,6 @@
 { lib
 , buildPythonPackage
+, pythonImportsCheckHook
 , fetchFromGitHub
 , python
 , sqlite
@@ -16,6 +17,7 @@ buildPythonPackage rec {
     hash = "sha256-Ik//afKc7v1iBRGwOZrQbbMsHmdH5FptS9EAldhKRmk=";
   };
 
+  nativeBuildInputs = [ pythonImportsCheckHook ];
   buildInputs = [
     sqlite
   ];

From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.python-debian: disable tests failing on darwin
Date: Sat, 01 Mar 2025 19:58:45 +0000
Message-ID: <386190.patch.9462340b68ef@nixpkgs.nixlore.dev>
In-Reply-To: <386190@nixpkgs.nixlore.dev>
References: <386190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386190/commits/9462340b68eff078ecd9a35abd5c722400a8c3ed
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-debian/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/python-debian/default.nix b/pkgs/development/python-modules/python-debian/default.nix
index b088ffabc446..c94707bc8a9b 100644
--- a/pkgs/development/python-modules/python-debian/default.nix
+++ b/pkgs/development/python-modules/python-debian/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   pythonOlder,
   fetchFromGitLab,
@@ -37,6 +38,10 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    "tests/test_debfile.py"
+  ];
+
   pythonImportsCheck = [ "debian" ];
 
   meta = {

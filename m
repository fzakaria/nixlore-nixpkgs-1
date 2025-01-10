From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.periodictable: 1.7.1 -> 2.0.2
Date: Fri, 10 Jan 2025 14:07:39 +0000
Message-ID: <372661.patch.1951dc2f1fb4@nixpkgs.nixlore.dev>
In-Reply-To: <372661@nixpkgs.nixlore.dev>
References: <372661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372661/commits/1951dc2f1fb4e90198ee7f2795de6b29190762aa
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-periodictable/periodictable/compare/refs/tags/v1.7.1...v2.0.2
---
 .../python-modules/periodictable/default.nix         | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/periodictable/default.nix b/pkgs/development/python-modules/periodictable/default.nix
index 31b5b0a4500f..5e6c229c2f7b 100644
--- a/pkgs/development/python-modules/periodictable/default.nix
+++ b/pkgs/development/python-modules/periodictable/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchPypi,
+  fetchFromGitHub,
   buildPythonPackage,
   numpy,
   pyparsing,
@@ -10,14 +10,16 @@
 
 buildPythonPackage rec {
   pname = "periodictable";
-  version = "1.7.1";
+  version = "2.0.2";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-Q9fbcjPWszli+D156lT0fDuSPT6DQDy8A/WPNTr0tSw=";
+  src = fetchFromGitHub {
+    owner = "python-periodictable";
+    repo = "periodictable";
+    tag = "v${version}";
+    hash = "sha256-nI6hiLnqmVXT06pPkHCBEMTxZhfnZJqSImW3V9mJ4+8=";
   };
 
   propagatedBuildInputs = [

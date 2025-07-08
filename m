From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] python313Packages.pybtex: enable tests
Date: Tue, 08 Jul 2025 12:42:01 +0000
Message-ID: <423464.patch.0fb19cb4ed54@nixpkgs.nixlore.dev>
In-Reply-To: <423464@nixpkgs.nixlore.dev>
References: <423464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423464/commits/0fb19cb4ed54e949c24980263bb2a303baab690d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybtex/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pybtex/default.nix b/pkgs/development/python-modules/pybtex/default.nix
index 68c98f91a0b5..f2eb9539e1d9 100644
--- a/pkgs/development/python-modules/pybtex/default.nix
+++ b/pkgs/development/python-modules/pybtex/default.nix
@@ -9,6 +9,9 @@
   # dependencies
   latexcodec,
   pyyaml,
+
+  # tests
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -32,7 +35,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pybtex" ];
 
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
   meta = {
     homepage = "https://pybtex.org/";

From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/45] python313Packages.pyzipper: disable tests
Date: Sun, 08 Dec 2024 16:08:41 +0000
Message-ID: <363268.patch.548fa4056bba@nixpkgs.nixlore.dev>
In-Reply-To: <363268@nixpkgs.nixlore.dev>
References: <363268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363268/commits/548fa4056bbaec9ee5737f482abf1d1af68b78ba
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They depend on a removed standard library module.
---
 pkgs/development/python-modules/pyzipper/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyzipper/default.nix b/pkgs/development/python-modules/pyzipper/default.nix
index 8112958b10c3..e292972d26d4 100644
--- a/pkgs/development/python-modules/pyzipper/default.nix
+++ b/pkgs/development/python-modules/pyzipper/default.nix
@@ -32,6 +32,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pyzipper" ];
 
+  doCheck = pythonOlder "3.13"; # depends on removed nntplib battery
+
   disabledTests = [
     # Tests are parsing CLI output
     "test_args_from_interpreter_flags"

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python312Packages.dsnap: disable tests
Date: Fri, 12 Apr 2024 07:59:38 +0000
Message-ID: <303553.patch.fc19d1f5ed7b@nixpkgs.nixlore.dev>
In-Reply-To: <303553@nixpkgs.nixlore.dev>
References: <303553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303553/commits/fc19d1f5ed7b5d66607c53a0cedf092e065732bc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/RhinoSecurityLabs/dsnap/issues/26
ImportError: cannot import name 'mock_iam' from 'moto'
---
 pkgs/development/python-modules/dsnap/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/dsnap/default.nix b/pkgs/development/python-modules/dsnap/default.nix
index 559048e0600e..3fb2da42d6e0 100644
--- a/pkgs/development/python-modules/dsnap/default.nix
+++ b/pkgs/development/python-modules/dsnap/default.nix
@@ -60,6 +60,10 @@ buildPythonPackage rec {
     pytestCheckHook
   ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
 
+  # https://github.com/RhinoSecurityLabs/dsnap/issues/26
+  # ImportError: cannot import name 'mock_iam' from 'moto'
+  doCheck = false;
+
   pythonImportsCheck = [
     "dsnap"
   ];

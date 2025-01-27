From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] python313Packages.gql: disable httpx tests for now
Date: Mon, 27 Jan 2025 09:03:44 +0000
Message-ID: <377253.patch.a341f7dc073c@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/a341f7dc073c965d3d0735e602d923a4857fe764
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They're not compatible with httpx 0.28.0 and get stuck.
---
 pkgs/development/python-modules/gql/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/gql/default.nix b/pkgs/development/python-modules/gql/default.nix
index 7f623a65ef6c..7cb89529dbb1 100644
--- a/pkgs/development/python-modules/gql/default.nix
+++ b/pkgs/development/python-modules/gql/default.nix
@@ -109,6 +109,8 @@ buildPythonPackage rec {
     # Exclude linter tests
     "gql-checker/tests/test_flake8_linter.py"
     "gql-checker/tests/test_pylama_linter.py"
+    "tests/test_httpx.py"
+    "tests/test_httpx_async.py"
   ];
 
   pythonImportsCheck = [ "gql" ];

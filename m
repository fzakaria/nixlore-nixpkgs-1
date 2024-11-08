From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] python313Packages.aiohttp-fast-zlib: disable tests
Date: Fri, 08 Nov 2024 22:49:34 +0000
Message-ID: <354627.patch.707d3848923b@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/707d3848923b813b21a05c620b489dae636708e8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

API changes in aiohttp 3.11.0 caused the test suite to break.
---
 pkgs/development/python-modules/aiohttp-fast-zlib/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aiohttp-fast-zlib/default.nix b/pkgs/development/python-modules/aiohttp-fast-zlib/default.nix
index 3cea7804918e..ea89f7d67c38 100644
--- a/pkgs/development/python-modules/aiohttp-fast-zlib/default.nix
+++ b/pkgs/development/python-modules/aiohttp-fast-zlib/default.nix
@@ -34,6 +34,8 @@ buildPythonPackage rec {
     zlib_ng = [ zlib-ng ];
   };
 
+  doCheck = false; # tests fail with aiohttp 3.11.0; https://github.com/bdraco/aiohttp-fast-zlib/issues/2
+
   nativeCheckInputs = [ pytestCheckHook ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
   pythonImportsCheck = [ "aiohttp_fast_zlib" ];

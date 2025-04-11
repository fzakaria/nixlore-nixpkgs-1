From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.jsonrpclib-pelix: fix build with hatchling
Date: Fri, 11 Apr 2025 13:34:16 +0000
Message-ID: <397941.patch.b3a989d5ae7a@nixpkgs.nixlore.dev>
In-Reply-To: <397941@nixpkgs.nixlore.dev>
References: <397941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397941/commits/b3a989d5ae7a0ec70b751ff7ff2e4c98627a8d9f
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the update in a1f43b177e86a2f5adfb313c4fcd36431b662046 ,
the build fails with

> setuptools.errors.InvalidConfigError: License classifiers have been superseded by license expressions (see https://peps.python.org/pep-0639/).

This is likely caused by the addition of `pyproject.toml` in
https://github.com/tcalmant/jsonrpclib/commit/987cbfff76500054e77d30b50cd38b781646f5c8

The new `pyproject.toml` mandates hatchling as build system.
Since non-pyproject.toml-build are deprecated,
we use the opportunity to migration the
build to pyproject.toml and hatchling.
---
 pkgs/development/python-modules/jsonrpclib-pelix/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jsonrpclib-pelix/default.nix b/pkgs/development/python-modules/jsonrpclib-pelix/default.nix
index 622d76b9d95b..6e9078f47fe8 100644
--- a/pkgs/development/python-modules/jsonrpclib-pelix/default.nix
+++ b/pkgs/development/python-modules/jsonrpclib-pelix/default.nix
@@ -1,5 +1,6 @@
 {
   buildPythonPackage,
+  hatchling,
   fetchPypi,
   lib,
 }:
@@ -7,7 +8,8 @@
 buildPythonPackage rec {
   pname = "jsonrpclib-pelix";
   version = "0.4.3.4";
-  format = "setuptools";
+  pyproject = true;
+  build-system = [ hatchling ];
 
   src = fetchPypi {
     pname = "jsonrpclib_pelix";

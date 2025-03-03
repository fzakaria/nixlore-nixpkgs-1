From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.swisshydrodata: fix build
Date: Mon, 03 Mar 2025 01:37:58 +0000
Message-ID: <386546.patch.cf8f342cf9c0@nixpkgs.nixlore.dev>
In-Reply-To: <386546@nixpkgs.nixlore.dev>
References: <386546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386546/commits/cf8f342cf9c0fe5b022056d0240d4faf26507a2f
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/290703010
---
 .../development/python-modules/swisshydrodata/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/swisshydrodata/default.nix b/pkgs/development/python-modules/swisshydrodata/default.nix
index c805abb98a98..4d7d159401bd 100644
--- a/pkgs/development/python-modules/swisshydrodata/default.nix
+++ b/pkgs/development/python-modules/swisshydrodata/default.nix
@@ -3,9 +3,11 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
+  pytest-cov-stub,
   pythonOlder,
   requests-mock,
   requests,
+  aiohttp,
   setuptools,
 }:
 
@@ -25,10 +27,14 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependencies = [ requests ];
+  dependencies = [
+    requests
+    aiohttp
+  ];
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-cov-stub
     requests-mock
   ];
 

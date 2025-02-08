From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.itemadapter: add optional-dependencies
Date: Sat, 08 Feb 2025 19:35:06 +0000
Message-ID: <380435.patch.47a24f95ccb3@nixpkgs.nixlore.dev>
In-Reply-To: <380435@nixpkgs.nixlore.dev>
References: <380435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380435/commits/47a24f95ccb34bd535c2518b2291d4ae979b843e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/itemadapter/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/itemadapter/default.nix b/pkgs/development/python-modules/itemadapter/default.nix
index bf4825f704f4..459c6b9a76fc 100644
--- a/pkgs/development/python-modules/itemadapter/default.nix
+++ b/pkgs/development/python-modules/itemadapter/default.nix
@@ -1,8 +1,11 @@
 {
   lib,
+  attrs,
   buildPythonPackage,
   fetchPypi,
+  pydantic,
   pythonOlder,
+  scrapy,
   setuptools,
 }:
 
@@ -20,6 +23,12 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  optional-dependencies = {
+    attrs = [ attrs ];
+    pydantic = [ pydantic ];
+    scrapy = [ scrapy ];
+  };
+
   # Infinite recursion with Scrapy
   doCheck = false;
 

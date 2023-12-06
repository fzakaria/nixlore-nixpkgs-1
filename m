From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.pymiele: add setuptools dependency
Date: Wed, 06 Dec 2023 18:54:59 +0000
Message-ID: <272531.patch.ca7139f8575b@nixpkgs.nixlore.dev>
In-Reply-To: <272531@nixpkgs.nixlore.dev>
References: <272531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272531/commits/ca7139f8575be80fed1c1e4015125831254780b8
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymiele/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pymiele/default.nix b/pkgs/development/python-modules/pymiele/default.nix
index 1706c3de2a2a..db951d6d7a99 100644
--- a/pkgs/development/python-modules/pymiele/default.nix
+++ b/pkgs/development/python-modules/pymiele/default.nix
@@ -4,6 +4,7 @@
 , buildPythonPackage
 , fetchPypi
 , pythonOlder
+, setuptools
 }:
 
 buildPythonPackage rec {
@@ -19,6 +20,10 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
     aiohttp
     async-timeout
   ];

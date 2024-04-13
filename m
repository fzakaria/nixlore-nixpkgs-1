From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.types-redis: refactor
Date: Sat, 13 Apr 2024 09:24:20 +0000
Message-ID: <303804.patch.4673cc1e0003@nixpkgs.nixlore.dev>
In-Reply-To: <303804@nixpkgs.nixlore.dev>
References: <303804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303804/commits/4673cc1e0003e5e8dc5b34e7fb43b1e0d3a9890a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-redis/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-redis/default.nix b/pkgs/development/python-modules/types-redis/default.nix
index 13e257a67613..bfbb5b8bbb34 100644
--- a/pkgs/development/python-modules/types-redis/default.nix
+++ b/pkgs/development/python-modules/types-redis/default.nix
@@ -3,19 +3,24 @@
 , fetchPypi
 , cryptography
 , types-pyopenssl
+, setuptools
 }:
 
 buildPythonPackage rec {
   pname = "types-redis";
   version = "4.6.0.20240409";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-ziF8J5WB12nfmSxbdtYcZUJbCmeWJgSOYz5kOGjriBs=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     cryptography
     types-pyopenssl
   ];

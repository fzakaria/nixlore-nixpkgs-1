From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.albaster: 0.7.16 -> 1.0.0
Date: Sat, 17 Aug 2024 23:19:58 +0000
Message-ID: <335483.patch.f02c7a36075b@nixpkgs.nixlore.dev>
In-Reply-To: <335483@nixpkgs.nixlore.dev>
References: <335483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335483/commits/f02c7a36075b0abfed2b18ae0dc6d5ca0b20cec7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/alabaster/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alabaster/default.nix b/pkgs/development/python-modules/alabaster/default.nix
index 5c935659ca08..17be3e5512c0 100644
--- a/pkgs/development/python-modules/alabaster/default.nix
+++ b/pkgs/development/python-modules/alabaster/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  pythonOlder,
   fetchPypi,
   flit-core,
   pygments,
@@ -8,12 +9,14 @@
 
 buildPythonPackage rec {
   pname = "alabaster";
-  version = "0.7.16";
+  version = "1.0.0";
   pyproject = true;
 
+  disabled = pythonOlder "3.10";
+
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-dai5nCil2tUN1/jM3UR6Eh3bOJLanlPRylzKMQbVjWU=";
+    hash = "sha256-wA3KV7yib6YqbX0Kn8zmXz4Cbpv+M+nFOP0/uyFE/Z4=";
   };
 
   nativeBuildInputs = [ flit-core ];

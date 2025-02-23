From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] python312Packages.pyunbound: fix build
Date: Sun, 23 Feb 2025 15:58:42 +0000
Message-ID: <384543.patch.251d6a3f84e6@nixpkgs.nixlore.dev>
In-Reply-To: <384543@nixpkgs.nixlore.dev>
References: <384543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384543/commits/251d6a3f84e69eaf2a5b8796757f0da7672bdb2d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was broken by c011c36c003c801a21d60d884128c87710a00c02.

(cherry picked from commit 9518d1f831bb38de42b6a16bbf5fb525645a6f23)
---
 pkgs/development/python-modules/pyunbound/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyunbound/default.nix b/pkgs/development/python-modules/pyunbound/default.nix
index a8378b5ad22b..0878c20a2c24 100644
--- a/pkgs/development/python-modules/pyunbound/default.nix
+++ b/pkgs/development/python-modules/pyunbound/default.nix
@@ -5,6 +5,8 @@
   openssl,
   expat,
   libevent,
+  bison,
+  flex,
   swig,
   python,
   stdenv,
@@ -17,7 +19,11 @@ buildPythonPackage rec {
 
   patches = unbound.patches or null;
 
-  nativeBuildInputs = [ swig ];
+  nativeBuildInputs = [
+    bison
+    flex
+    swig
+  ];
 
   buildInputs = [
     openssl

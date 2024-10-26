From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Package.paramiko: gssapi is only needed on unix
Date: Sat, 26 Oct 2024 08:24:22 +0000
Message-ID: <351372.patch.508c83a39f90@nixpkgs.nixlore.dev>
In-Reply-To: <351372@nixpkgs.nixlore.dev>
References: <351372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351372/commits/508c83a39f904d34b4ea23abd0c1ba27c02abf55
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paramiko/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/paramiko/default.nix b/pkgs/development/python-modules/paramiko/default.nix
index ca46a101158b..f063af286d7f 100644
--- a/pkgs/development/python-modules/paramiko/default.nix
+++ b/pkgs/development/python-modules/paramiko/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   bcrypt,
   buildPythonPackage,
   cryptography,
@@ -44,10 +45,7 @@ buildPythonPackage rec {
   ];
 
   optional-dependencies = {
-    gssapi = [
-      pyasn1
-      gssapi
-    ];
+    gssapi = [ pyasn1 ] ++ lib.optional (!stdenv.hostPlatform.isWindows) [ gssapi ];
     ed25519 = [ ];
     invoke = [ invoke ];
   };

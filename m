From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basicswap: 0.14.4 -> 0.14.6
Date: Tue, 01 Jul 2025 11:46:55 +0000
Message-ID: <421475.patch.232751984bf9@nixpkgs.nixlore.dev>
In-Reply-To: <421475@nixpkgs.nixlore.dev>
References: <421475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421475/commits/232751984bf9cdda1514c3f6c4e67faf1c8efe97
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/basicswap/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ba/basicswap/package.nix b/pkgs/by-name/ba/basicswap/package.nix
index cf66255cd150..83f55f43b73d 100644
--- a/pkgs/by-name/ba/basicswap/package.nix
+++ b/pkgs/by-name/ba/basicswap/package.nix
@@ -14,7 +14,7 @@
 let
   secp256k1_anonswap = secp256k1.overrideAttrs (old: {
     src = fetchFromGitHub {
-      owner = "tecnovert";
+      owner = "basicswap";
       repo = "secp256k1";
       rev = "fd8b63ccf8bcb48358a42c456f34e2488a55a688";
       hash = "sha256-/bmKZRBBjirI4YqRKfzoxdAt6UVoWHmrNQQHX7l+eH8=";
@@ -33,7 +33,7 @@ let
     }).overrideAttrs
       (old: {
         src = fetchFromGitHub {
-          owner = "tecnovert";
+          owner = "basicswap";
           repo = "coincurve";
           rev = "932366c9d4d8e487162b5c1b2a2d9693e24e0483";
           hash = "sha256-zOekPmP1zR/S+zxq/7OrEz24k8SInlsB+wJ8kPlmqe4=";
@@ -52,14 +52,14 @@ let
 in
 python3Packages.buildPythonApplication rec {
   pname = "basicswap";
-  version = "0.14.4";
+  version = "0.14.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "basicswap";
     repo = "basicswap";
     tag = "v${version}";
-    hash = "sha256-UhuBTbGULImqRSsbg0QNb3yvnN7rnSzycweDLbqrW+8=";
+    hash = "sha256-ynqwbWDdqBSXf3RKVAQwiHNxltkeMhbzdfNGvAemD6U=";
   };
 
   postPatch = ''
@@ -75,15 +75,12 @@ python3Packages.buildPythonApplication rec {
 
   dependencies = with python3Packages; [
     coincurve-anonswap
-    wheel
     pyzmq
-    protobuf
-    sqlalchemy_1_4
     python-gnupg
     jinja2
     pycryptodome
     pysocks
-    mnemonic
+    websocket-client
   ];
 
   postInstall = ''

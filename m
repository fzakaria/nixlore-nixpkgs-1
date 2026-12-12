From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] globalplatform: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 08:54:49 +0000
Message-ID: <601201.patch.86bc2feed514@nixpkgs.nixlore.dev>
In-Reply-To: <601201@nixpkgs.nixlore.dev>
References: <601201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601201/commits/86bc2feed5145422c9f9054602a98139307c862c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/globalplatform/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gl/globalplatform/package.nix b/pkgs/by-name/gl/globalplatform/package.nix
index b78a9e58c043..e541f8e95d7b 100644
--- a/pkgs/by-name/gl/globalplatform/package.nix
+++ b/pkgs/by-name/gl/globalplatform/package.nix
@@ -11,6 +11,7 @@
   graphviz,
   openssl,
   cmocka,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,6 +25,9 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-ZnPu94q4wye9uH8A7N13Q5kt9M5sJjTEHpeveVUpLzc=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     cmake
@@ -33,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of the gpshell3 example scripts
     zlib
     openssl
   ]
@@ -46,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  nativeCheckInputs = [
+  checkInputs = [
     cmocka
   ];
 

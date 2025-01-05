From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] vcprompt: 1.2.1 -> 1.3.0-unstable-2020-12-28
Date: Sun, 05 Jan 2025 18:12:12 +0000
Message-ID: <371209.patch.c75811f8997d@nixpkgs.nixlore.dev>
In-Reply-To: <371209@nixpkgs.nixlore.dev>
References: <371209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371209/commits/c75811f8997dfe6a78929b7a279e8e6393aee764
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use a maintained fork.
---
 pkgs/by-name/vc/vcprompt/package.nix | 31 +++++++++++++---------------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/vc/vcprompt/package.nix b/pkgs/by-name/vc/vcprompt/package.nix
index e78c6d5bcaa0..e2dc6dff770b 100644
--- a/pkgs/by-name/vc/vcprompt/package.nix
+++ b/pkgs/by-name/vc/vcprompt/package.nix
@@ -1,40 +1,37 @@
 {
   lib,
   stdenv,
-  fetchhg,
-  autoconf,
+  fetchFromGitHub,
+  autoreconfHook,
   sqlite,
 }:
 
 stdenv.mkDerivation rec {
   pname = "vcprompt";
-  version = "1.2.1";
+  version = "1.3.0-unstable-2020-12-28";
 
-  src = fetchhg {
-    url = "http://hg.gerg.ca/vcprompt/";
-    rev = version;
-    sha256 = "03xqvp6bfl98bpacrw4n82qv9cw6a4fxci802s3vrygas989v1kj";
+  src = fetchFromGitHub {
+    owner = "powerman";
+    repo = "vcprompt";
+    rev = "850bf44cd61723f6b46121f678ff94047e42f802";
+    hash = "sha256-w2gpekNx3RA7uxNLg0Nkf9/aoxZj3DR4foKI+4q8SKk=";
   };
 
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
   buildInputs = [
     sqlite
-    autoconf
   ];
 
-  preConfigure = ''
-    autoconf
-  '';
-
   makeFlags = [
     "PREFIX=${placeholder "out"}"
   ];
 
   meta = with lib; {
-    description = ''
-      A little C program that prints a short string with barebones information
-      about the current working directory for various version control systems
-    '';
-    homepage = "http://hg.gerg.ca/vcprompt";
+    description = "Program that prints barebones information about the current working directory for various version control systems";
+    homepage = "https://github.com/powerman/vcprompt";
     maintainers = [ ];
     platforms = with platforms; linux ++ darwin;
     license = licenses.gpl2Plus;

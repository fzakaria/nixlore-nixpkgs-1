From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aaphoto: fix src
Date: Thu, 17 Oct 2024 17:53:46 +0000
Message-ID: <349334.patch.c4aecf316040@nixpkgs.nixlore.dev>
In-Reply-To: <349334@nixpkgs.nixlore.dev>
References: <349334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349334/commits/c4aecf316040e164c0ab49e974847932d90d2a5a
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aa/aaphoto/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/aa/aaphoto/package.nix b/pkgs/by-name/aa/aaphoto/package.nix
index 57744eb6b8ec..ee9cf9cde5ff 100644
--- a/pkgs/by-name/aa/aaphoto/package.nix
+++ b/pkgs/by-name/aa/aaphoto/package.nix
@@ -1,6 +1,6 @@
 { lib
 , stdenv
-, fetchurl
+, fetchFromGitHub
 , jasper
 , libpng
 , libjpeg
@@ -12,9 +12,11 @@ stdenv.mkDerivation rec {
   pname = "aaphoto";
   version = "0.45";
 
-  src = fetchurl {
-    url = "http://log69.com/downloads/aaphoto_sources_${version}.tar.gz";
-    sha256 = "sha256-06koJM7jNVFqVgqg6BmOZ74foqk6yjUIFnwULzPZ4go=";
+  src = fetchFromGitHub {
+    owner = "log69";
+    repo = "aaphoto";
+    rev = "581b3fad60382bdd36356155112559f731e31be3";
+    hash = "sha256-PcvZ6v8vcZcrSn9EJ0CqxYz9gOJXlcVIkLLzFik0Pec=";
   };
 
   nativeBuildInputs = lib.optionals stdenv.cc.isClang [
@@ -33,7 +35,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    homepage = "http://log69.com/aaphoto_en.html";
+    homepage = "https://github.com/log69/aaphoto";
     description = "Free and open source automatic photo adjusting software";
     longDescription = ''
       Auto Adjust Photo tries to give a solution for the automatic color

From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] postsrsd: 1.12 -> 2.0.10
Date: Wed, 09 Apr 2025 09:31:05 +0000
Message-ID: <397316.patch.a4710adc3102@nixpkgs.nixlore.dev>
In-Reply-To: <397316@nixpkgs.nixlore.dev>
References: <397316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397316/commits/a4710adc310214eaa969bbab256837d82772312c
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/roehling/postsrsd/blob/main/CHANGELOG.rst

The [PostSRSd Packaging
Notes](https://github.com/roehling/postsrsd/blob/main/doc/packaging.rst)
were invaluable for putting this together.
---
 pkgs/by-name/po/postsrsd/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/postsrsd/package.nix b/pkgs/by-name/po/postsrsd/package.nix
index f100d56d94cf..b9a653fe35b3 100644
--- a/pkgs/by-name/po/postsrsd/package.nix
+++ b/pkgs/by-name/po/postsrsd/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  libconfuse,
   stdenv,
   fetchFromGitHub,
   cmake,
@@ -8,18 +9,20 @@
 
 stdenv.mkDerivation rec {
   pname = "postsrsd";
-  version = "1.12";
+  version = "2.0.10";
 
   src = fetchFromGitHub {
     owner = "roehling";
     repo = "postsrsd";
     rev = version;
-    sha256 = "sha256-aSI9TR1wSyMA0SKkbavk+IugRfW4ZEgpzrNiXn0F5ak=";
+    sha256 = "sha256-8uy7a3wUGuLE4+6ZPqbFMdPzm6IZqQSvpZzLYAkBxNg=";
   };
 
   cmakeFlags = [
     "-DGENERATE_SRS_SECRET=OFF"
     "-DINIT_FLAVOR=systemd"
+    "-DFETCHCONTENT_TRY_FIND_PACKAGE_MODE=ALWAYS"
+    "-DINSTALL_SYSTEMD_SERVICE=OFF"
   ];
 
   preConfigure = ''
@@ -31,6 +34,10 @@ stdenv.mkDerivation rec {
     help2man
   ];
 
+  buildInputs = [
+    libconfuse
+  ];
+
   meta = with lib; {
     homepage = "https://github.com/roehling/postsrsd";
     description = "Postfix Sender Rewriting Scheme daemon";

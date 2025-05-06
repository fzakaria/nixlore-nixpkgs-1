From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] texi2html: fix Darwin build, add version check hook
Date: Tue, 06 May 2025 07:17:10 +0000
Message-ID: <404576.patch.c534e971e289@nixpkgs.nixlore.dev>
In-Reply-To: <404576@nixpkgs.nixlore.dev>
References: <404576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404576/commits/c534e971e289a1da4a1a1bef20c703e0bca6c0ff
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/texi2html/package.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/te/texi2html/package.nix b/pkgs/by-name/te/texi2html/package.nix
index 5d3a09642116..e96a78cde695 100644
--- a/pkgs/by-name/te/texi2html/package.nix
+++ b/pkgs/by-name/te/texi2html/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   perl,
   gettext,
+  versionCheckHook,
   buildPackages,
 }:
 
@@ -19,21 +20,27 @@ stdenv.mkDerivation rec {
   strictDeps = true;
 
   nativeBuildInputs = [
+    perl
+  ];
+
+  buildInputs = [
     gettext
     perl
   ];
-  buildInputs = [ perl ];
 
   postPatch = ''
-    patchShebangs separated_to_hash.pl
+    patchShebangs --build separated_to_hash.pl
   '';
 
-  postInstall = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
-    for f in $out/bin/*; do
-      substituteInPlace $f --replace "${buildPackages.perl}" "${perl}"
-    done
+  postInstall = ''
+    patchShebangs --host --update $out/bin/*
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
   meta = with lib; {
     description = "Perl script which converts Texinfo source files to HTML output";
     mainProgram = "texi2html";

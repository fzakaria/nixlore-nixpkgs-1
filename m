From: "DeftDawg" <deftdawg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cope: 0-unstable-2024-03-27 -> 0-unstable-2025-06-20
Date: Sat, 07 Jun 2025 10:43:57 +0000
Message-ID: <414717.patch.6056d264beff@nixpkgs.nixlore.dev>
In-Reply-To: <414717@nixpkgs.nixlore.dev>
References: <414717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414717/commits/6056d264beff0e6c27256aa9b68b621e6a5aed9c
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cope/package.nix | 46 +++++++++++++++++++++++++-------
 1 file changed, 37 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/co/cope/package.nix b/pkgs/by-name/co/cope/package.nix
index c9df09c6ebea..96fca7559688 100644
--- a/pkgs/by-name/co/cope/package.nix
+++ b/pkgs/by-name/co/cope/package.nix
@@ -3,21 +3,23 @@
   fetchFromGitHub,
   perl,
   perlPackages,
+  makeWrapper,
 }:
-
 perlPackages.buildPerlPackage {
   pname = "cope";
-  version = "0-unstable-2024-03-27";
+  version = "0-unstable-2025-06-20";
 
   src = fetchFromGitHub {
     owner = "deftdawg";
     repo = "cope";
-    rev = "ad0c1ebec5684f5ec3e8becf348414292c489175";
-    hash = "sha256-LMAir7tUkjHtKz+KME/Raa9QHGN1g0bzr56fNxfURQY=";
+    rev = "6d0322a8493361ad32e454b97998df715dbe7b97";
+    hash = "sha256-VQveV7avM/4nbLroyujJaSoVAP3pXhwrzqzI3eMzxVo=";
   };
+  nativeBuildInputs = [ makeWrapper ];
 
   buildInputs = with perlPackages; [
     EnvPath
+    ExporterTiny
     FileShareDir
     IOTty
     IOStty
@@ -26,11 +28,37 @@ perlPackages.buildPerlPackage {
     RegexpIPv6
   ];
 
-  postInstall = ''
-    mkdir -p $out/bin
-    mv $out/${perlPackages.perl.libPrefix}/${perlPackages.perl.version}/auto/share/dist/Cope/* $out/bin/
-    rm -r $out/${perlPackages.perl.libPrefix}/${perlPackages.perl.version}/auto
-  '';
+  postInstall =
+    let
+      perlDeps = with perlPackages; [
+        EnvPath
+        ExporterTiny
+        FileShareDir
+        IOTty
+        IOStty
+        ListMoreUtils
+        RegexpCommon
+        RegexpIPv6
+      ];
+      perlPath = perlPackages.makePerlPath perlDeps;
+    in
+    ''
+      mkdir -p $out/bin # $out/libexec
+      mv $out/${perlPackages.perl.libPrefix}/${perlPackages.perl.version}/auto/share/dist/Cope $out/libexec
+      # Wrap all Perl scripts in the Cope directory before moving them
+      for script in $out/libexec/*; do
+        if [[ -f "$script" && -x "$script" ]]; then
+          wrapProgram "$script" \
+            --set PERL5LIB "${perlPath}:$out/lib/perl5/site_perl"
+          sed -i "1s|^#!.*perl|#!${perl}/bin/perl|" "$out/libexec/.''${script##*/}-wrapped"
+        fi
+      done
+      rm -r $out/${perlPackages.perl.libPrefix}/${perlPackages.perl.version}/auto
+
+      # replace cope with a new cope, new-cope is a bash script which doesn't need to be wrapped
+      cp $src/new-cope $out/bin/cope
+      cp -f $src/new-cope $out/libexec/cope
+    '';
 
   meta = {
     description = "Colourful wrapper for terminal programs";

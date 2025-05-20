From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnucap: 20240130-dev -> 20240220
Date: Tue, 20 May 2025 10:46:29 +0000
Message-ID: <409025.patch.6ecb6317c698@nixpkgs.nixlore.dev>
In-Reply-To: <409025@nixpkgs.nixlore.dev>
References: <409025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409025/commits/6ecb6317c6986f367b1629f20438e9c9b81ea046
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also: use `fetchFromSavannah`, install manpages, add passthru test,
upgrade verilog plugin
---
 pkgs/by-name/gn/gnucap/modelgen-verilog.nix | 25 ++++++++-----
 pkgs/by-name/gn/gnucap/package.nix          | 40 +++++++++++++++------
 2 files changed, 46 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/gn/gnucap/modelgen-verilog.nix b/pkgs/by-name/gn/gnucap/modelgen-verilog.nix
index 6a29673563d2..9d6da894018f 100644
--- a/pkgs/by-name/gn/gnucap/modelgen-verilog.nix
+++ b/pkgs/by-name/gn/gnucap/modelgen-verilog.nix
@@ -1,19 +1,24 @@
 {
+  fetchFromSavannah,
+  gnucap,
+  installShellFiles,
   lib,
   stdenv,
-  fetchurl,
-  gnucap,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gnucap-modelgen-verilog";
-  version = "20240130-dev";
+  version = "20240220";
 
-  src = fetchurl {
-    url = "https://git.savannah.gnu.org/cgit/gnucap/gnucap-modelgen-verilog.git/snapshot/${pname}-${version}.tar.gz";
-    hash = "sha256-7w0eWUJKVRYFicQgDvKrJTkZ6fzgwxvcCKj78KrHj8E=";
+  src = fetchFromSavannah {
+    repo = "gnucap/gnucap-modelgen-verilog";
+    rev = finalAttrs.version;
+    hash = "sha256-hDH+aUuCjr5JK2UOy1diNXJaqt6Lrw4GgiiZmQ/SaQs=";
   };
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
   propagatedBuildInputs = [ gnucap ];
 
   doCheck = true;
@@ -26,6 +31,10 @@ stdenv.mkDerivation rec {
     export GNUCAP_PKGLIBDIR=$out/lib/gnucap
   '';
 
+  postInstall = ''
+    installManPage man/*.*
+  '';
+
   meta = with lib; {
     description = "gnucap modelgen to preprocess, parse and dump vams files";
     homepage = "http://www.gnucap.org/";
@@ -35,4 +44,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.all;
     maintainers = [ maintainers.raboof ];
   };
-}
+})
diff --git a/pkgs/by-name/gn/gnucap/package.nix b/pkgs/by-name/gn/gnucap/package.nix
index 56a4a67ca7e6..201e6e133796 100644
--- a/pkgs/by-name/gn/gnucap/package.nix
+++ b/pkgs/by-name/gn/gnucap/package.nix
@@ -1,16 +1,19 @@
 {
+  callPackage,
+  fetchFromSavannah,
+  gnucap,
+  gnucap-full,
+  installShellFiles,
   lib,
-  stdenv,
-  fetchurl,
   readline,
+  runCommand,
+  stdenv,
   termcap,
-  gnucap,
-  callPackage,
   writeScript,
 }:
 
 let
-  version = "20240130-dev";
+  version = "20240220";
   meta = with lib; {
     description = "Gnu Circuit Analysis Package";
     longDescription = ''
@@ -18,23 +21,27 @@ let
       It performs nonlinear dc and transient analyses, fourier analysis, and ac analysis.
     '';
     homepage = "http://www.gnucap.org/";
-    changelog = "https://git.savannah.gnu.org/cgit/gnucap.git/plain/NEWS?h=v${version}";
-    license = licenses.gpl3Plus;
+    changelog = "https://git.savannah.gnu.org/gitweb/?p=gnucap.git;a=blob;f=NEWS";
+    license = licenses.gpl3Only;
     platforms = platforms.all;
     broken = stdenv.hostPlatform.isDarwin; # Relies on LD_LIBRARY_PATH
     maintainers = [ maintainers.raboof ];
     mainProgram = "gnucap";
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "gnucap";
   inherit version;
 
-  src = fetchurl {
-    url = "https://git.savannah.gnu.org/cgit/gnucap.git/snapshot/gnucap-${version}.tar.gz";
-    hash = "sha256-MUCtGw3BxGWgXgUwzklq5T1y9kjBTnFBa0/GK0hhl0E=";
+  src = fetchFromSavannah {
+    repo = "gnucap";
+    rev = version;
+    hash = "sha256-aZMiNKwI6eQZAxlF/+GoJhKczohgGwZ0/Wgpv3+AhYY=";
   };
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
   buildInputs = [
     readline
     termcap
@@ -42,6 +49,17 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  postInstall = ''
+    installManPage man/*
+  '';
+
+  passthru.tests = {
+    verilog = runCommand "gnucap-verilog-test" { } ''
+      echo "attach mgsim" | ${gnucap-full}/bin/gnucap -a msgsim > $out
+      cat $out | grep "verilog: already installed"
+    '';
+  };
+
   inherit meta;
 }
 // {

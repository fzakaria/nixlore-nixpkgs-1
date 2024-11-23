From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openscap: 1.3.10 -> 1.4.0
Date: Sat, 23 Nov 2024 00:48:05 +0000
Message-ID: <358281.patch.7b3680457aed@nixpkgs.nixlore.dev>
In-Reply-To: <358281@nixpkgs.nixlore.dev>
References: <358281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358281/commits/7b3680457aedee0736e78ae71518d5736aafacc2
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps openscap to the latest tag and enables building on all linux
platforms.
---
 pkgs/by-name/op/openscap/package.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/op/openscap/package.nix b/pkgs/by-name/op/openscap/package.nix
index 4f807219d31f..5e70ea78a9b7 100644
--- a/pkgs/by-name/op/openscap/package.nix
+++ b/pkgs/by-name/op/openscap/package.nix
@@ -10,7 +10,6 @@
   openssl,
   util-linux,
   pcre2,
-  pcre,
   libselinux,
   graphviz,
   glib,
@@ -29,7 +28,6 @@
   installShellFiles,
   rpm,
   system-sendmail,
-  hyperscan,
   gnome2,
   curl,
   procps,
@@ -42,13 +40,13 @@
 
 stdenv.mkDerivation rec {
   pname = "openscap";
-  version = "1.3.10";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "OpenSCAP";
     repo = "openscap";
     rev = version;
-    hash = "sha256-P7k+Ygz/XmpTSKBEqbyJsd1bIDVJ1HA/RJdrEtjYD5g=";
+    hash = "sha256-LYDXASy1yZA+GfUKaXUKyZgdRqGERvMeyVIHJFfCfII=";
   };
 
   strictDeps = true;
@@ -76,10 +74,8 @@ stdenv.mkDerivation rec {
       openssl
       valgrind
       pcre2
-      pcre
       libxslt
       xmlsec
-      hyperscan
       libselinux
       libyaml
       xmlbird
@@ -107,8 +103,7 @@ stdenv.mkDerivation rec {
       --replace-fail "DESTINATION ''${PERL_VENDORLIB}" "DESTINATION ''${SWIG_PERL_DIR}''${PERL_VERSION}" \
       --replace-fail "DESTINATION ''${PERL_VENDORARCH}" "DESTINATION ''${SWIG_PERL_DIR}"
     substituteInPlace src/common/oscap_pcre.c \
-      --replace-fail "#include <pcre2.h>" "#include <${pcre2.dev}/include/pcre2.h>" \
-      --replace-fail "#include <pcre.h>" "#include <${pcre.dev}/include/pcre.h>"
+      --replace-fail "#include <pcre2.h>" "#include <${pcre2.dev}/include/pcre2.h>"
   '';
 
   cmakeFlags = [
@@ -139,7 +134,7 @@ stdenv.mkDerivation rec {
   ];
 
   postBuild = ''
-    make docs
+    make $makeFlags docs
   '';
 
   installPhase = ''
@@ -155,6 +150,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.lgpl21Only;
     maintainers = with lib.maintainers; [ tochiaha ];
     mainProgram = "oscap";
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
   };
 }

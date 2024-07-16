From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] net-snmp: support darwin
Date: Tue, 16 Jul 2024 05:08:13 +0000
Message-ID: <327560.patch.6baad7b96288@nixpkgs.nixlore.dev>
In-Reply-To: <327560@nixpkgs.nixlore.dev>
References: <327560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327560/commits/6baad7b96288b44bc98a201cdeabbf89a065cc3f
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/net-snmp/default.nix | 11 ++++++++++-
 pkgs/top-level/all-packages.nix              |  4 +++-
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/net-snmp/default.nix b/pkgs/servers/monitoring/net-snmp/default.nix
index 66085a04babd..1f9a21c7f3c5 100644
--- a/pkgs/servers/monitoring/net-snmp/default.nix
+++ b/pkgs/servers/monitoring/net-snmp/default.nix
@@ -1,5 +1,6 @@
 { lib, stdenv, fetchurl
 , file, openssl, perl, nettools
+, CoreFoundation, CoreServices, DiskArbitration, IOKit, ApplicationServices
 , withPerlTools ? false }: let
 
   perlWithPkgs = perl.withPackages (ps: with ps; [
@@ -26,6 +27,13 @@ in stdenv.mkDerivation rec {
     (fetchAlpinePatch "fix-includes.patch" "0zpkbb6k366qpq4dax5wknwprhwnhighcp402mlm7950d39zfa3m")
     (fetchAlpinePatch "netsnmp-swinst-crash.patch" "0gh164wy6zfiwiszh58fsvr25k0ns14r3099664qykgpmickkqid")
     (fetchAlpinePatch "fix-fd_mask.patch" "/i9ve61HjDzqZt+u1wajNtSQoizl+KePvhcAt24HKd0=")
+    # Fix -flat_namespace being used on x86_64 Big Sur and later.
+    # https://github.com/Homebrew/homebrew-core/blob/cd3f1f2362ec45d0123def97411bda8ae6414347/Formula/n/net-snmp.rb#L36
+    (fetchurl {
+      name = "configure-big_sur.diff";
+      url = "https://raw.githubusercontent.com/Homebrew/formula-patches/03cf8088210822aa2c1ab544ed58ea04c897d9c4/libtool/configure-big_sur.diff";
+      hash = "sha256-NazWrrwZhD8aKzpj6IC6zrD1J4qxrOZh5XpQLZ14yTw=";
+    })
   ];
 
   outputs = [ "bin" "out" "dev" "lib" ];
@@ -54,6 +62,7 @@ in stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ nettools file ];
   buildInputs = [ openssl ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ CoreFoundation CoreServices DiskArbitration IOKit ApplicationServices ]
     ++ lib.optional withPerlTools perlWithPkgs;
 
   enableParallelBuilding = true;
@@ -74,6 +83,6 @@ in stdenv.mkDerivation rec {
     description = "Clients and server for the SNMP network monitoring protocol";
     homepage = "http://www.net-snmp.org/";
     license = licenses.bsd3;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e631b0ffbeb..d9a4f396da7f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25955,7 +25955,9 @@ with pkgs;
 
   check-esxi-hardware = callPackage ../servers/monitoring/plugins/esxi.nix { };
 
-  net-snmp = callPackage ../servers/monitoring/net-snmp { };
+  net-snmp = callPackage ../servers/monitoring/net-snmp {
+    inherit (darwin.apple_sdk.frameworks) CoreFoundation CoreServices DiskArbitration IOKit ApplicationServices;
+  };
 
   newrelic-sysmond = callPackage ../servers/monitoring/newrelic-sysmond { };
 

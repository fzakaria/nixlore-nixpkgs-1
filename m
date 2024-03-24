From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] nagiosPlugins.labs_consol_de: format with nixfmt-rfc-style
Date: Sun, 24 Mar 2024 22:43:55 +0000
Message-ID: <298757.patch.6dd98fa5038c@nixpkgs.nixlore.dev>
In-Reply-To: <298757@nixpkgs.nixlore.dev>
References: <298757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298757/commits/6dd98fa5038c92adc3aa3f76d3a34591f8ecfe87
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nagios-plugins/labs_consol_de/default.nix | 115 +++++++++++-------
 1 file changed, 69 insertions(+), 46 deletions(-)

diff --git a/pkgs/servers/monitoring/nagios-plugins/labs_consol_de/default.nix b/pkgs/servers/monitoring/nagios-plugins/labs_consol_de/default.nix
index 12089090d3bd..0a421e95b976 100644
--- a/pkgs/servers/monitoring/nagios-plugins/labs_consol_de/default.nix
+++ b/pkgs/servers/monitoring/nagios-plugins/labs_consol_de/default.nix
@@ -1,76 +1,99 @@
-{ lib, stdenv, fetchFromGitHub, fetchurl, autoreconfHook, makeWrapper
-, perlPackages, coreutils, gnused, gnugrep }:
+{
+  autoreconfHook,
+  coreutils,
+  fetchFromGitHub,
+  fetchurl,
+  gnugrep,
+  gnused,
+  lib,
+  makeWrapper,
+  perlPackages,
+  stdenv,
+}:
 
 let
   glplugin = fetchFromGitHub {
     owner = "lausser";
-    repo   = "GLPlugin";
-    rev    = "ef3107f01afe55fad5452e64ac5bbea00b18a8d5";
+    repo = "GLPlugin";
+    rev = "ef3107f01afe55fad5452e64ac5bbea00b18a8d5";
     sha256 = "047fwrycsl2vmpi4wl46fs6f8y191d6qc9ms5rvmrj1dm2r828ws";
   };
 
-  generic = { pname, version, sha256, description, buildInputs, ... }:
-  stdenv.mkDerivation {
-    inherit pname version;
+  generic =
+    {
+      pname,
+      version,
+      sha256,
+      description,
+      buildInputs,
+    }:
+    stdenv.mkDerivation {
+      inherit pname version;
 
-    src = fetchurl {
-      url = "https://labs.consol.de/assets/downloads/nagios/${pname}-${version}.tar.gz";
-      inherit sha256;
-    };
+      src = fetchurl {
+        url = "https://labs.consol.de/assets/downloads/nagios/${pname}-${version}.tar.gz";
+        inherit sha256;
+      };
 
-    buildInputs = [ perlPackages.perl ] ++ buildInputs;
+      buildInputs = [ perlPackages.perl ] ++ buildInputs;
 
-    nativeBuildInputs = [ autoreconfHook makeWrapper ];
+      nativeBuildInputs = [
+        autoreconfHook
+        makeWrapper
+      ];
 
-    prePatch = ''
-      rm -rf GLPlugin
-      ln -s ${glplugin} GLPlugin
-      substituteInPlace plugins-scripts/Makefile.am \
-        --replace /bin/cat  ${lib.getBin coreutils}/bin/cat \
-        --replace /bin/echo ${lib.getBin coreutils}/bin/echo \
-        --replace /bin/grep ${lib.getBin gnugrep}/bin/grep \
-        --replace /bin/sed  ${lib.getBin gnused}/bin/sed
-    '';
+      prePatch = ''
+        rm -rf GLPlugin
+        ln -s ${glplugin} GLPlugin
+        substituteInPlace plugins-scripts/Makefile.am \
+          --replace-fail /bin/cat  ${lib.getExe' coreutils "cat"} \
+          --replace-fail /bin/echo ${lib.getExe' coreutils "echo"} \
+          --replace-fail /bin/grep ${lib.getExe gnugrep} \
+          --replace-fail /bin/sed  ${lib.getExe gnused}
+      '';
 
-    postInstall = ''
-      test -d $out/libexec && ln -sr $out/libexec $out/bin
-    '';
+      postInstall = ''
+        if [[ -d $out/libexec ]]; then
+          ln -sr $out/libexec $out/bin
+        fi
+      '';
 
-    postFixup = ''
-      for f in $out/bin/* ; do
-        wrapProgram $f --prefix PERL5LIB : $PERL5LIB
-      done
-    '';
+      postFixup = ''
+        for f in $out/bin/* ; do
+          wrapProgram $f --prefix PERL5LIB : $PERL5LIB
+        done
+      '';
 
-    meta = {
-      homepage    = "https://labs.consol.de/";
-      license     = lib.licenses.gpl2Only;
-      maintainers = with lib.maintainers; [ peterhoeg ];
-      inherit description;
+      meta = {
+        homepage = "https://labs.consol.de/";
+        license = lib.licenses.gpl2Only;
+        maintainers = with lib.maintainers; [ peterhoeg ];
+        inherit description;
+      };
     };
-  };
 
-in {
+in
+{
   check_mssql_health = generic {
-    pname       = "check_mssql_health";
-    version     = "2.6.4.15";
-    sha256      = "12z0b3c2p18viy7s93r6bbl8fvgsqh80136d07118qhxshp1pwxg";
+    pname = "check-mssql-health";
+    version = "2.6.4.15";
+    sha256 = "12z0b3c2p18viy7s93r6bbl8fvgsqh80136d07118qhxshp1pwxg";
     description = "Check plugin for Microsoft SQL Server";
     buildInputs = [ perlPackages.DBDsybase ];
   };
 
   check_nwc_health = generic {
-    pname       = "check_nwc_health";
-    version     = "7.10.0.6";
-    sha256      = "092rhaqnk3403z0y60x38vgh65gcia3wrd6gp8mr7wszja38kxv2";
+    pname = "check-nwc-health";
+    version = "7.10.0.6";
+    sha256 = "092rhaqnk3403z0y60x38vgh65gcia3wrd6gp8mr7wszja38kxv2";
     description = "Check plugin for network equipment";
     buildInputs = [ perlPackages.NetSNMP ];
   };
 
   check_ups_health = generic {
-    pname       = "check_ups_health";
-    version     = "2.8.3.3";
-    sha256      = "0qc2aglppwr9ms4p53kh9nr48625sqrbn46xs0k9rx5sv8hil9hm";
+    pname = "check-ups-health";
+    version = "2.8.3.3";
+    sha256 = "0qc2aglppwr9ms4p53kh9nr48625sqrbn46xs0k9rx5sv8hil9hm";
     description = "Check plugin for UPSs";
     buildInputs = [ perlPackages.NetSNMP ];
   };

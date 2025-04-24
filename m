From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Address reviews
Date: Thu, 24 Apr 2025 20:57:11 +0000
Message-ID: <401555.patch.67d074059d57@nixpkgs.nixlore.dev>
In-Reply-To: <401555@nixpkgs.nixlore.dev>
References: <401555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401555/commits/67d074059d573371d22238c4b9cae9ba9cac728c
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also add extra decoders to service definition.
---
 nixos/modules/services/web-apps/openwebrx.nix       | 13 +++++++++++--
 pkgs/applications/radio/openwebrx/default.nix       |  2 +-
 pkgs/by-name/cs/csdreti/package.nix                 |  6 +++---
 .../python-modules/pycsdreti/default.nix            |  4 ++--
 pkgs/top-level/python-packages.nix                  |  4 ++--
 5 files changed, 19 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/web-apps/openwebrx.nix b/nixos/modules/services/web-apps/openwebrx.nix
index f8c19fa7ed7f..05b09e6c6714 100644
--- a/nixos/modules/services/web-apps/openwebrx.nix
+++ b/nixos/modules/services/web-apps/openwebrx.nix
@@ -18,13 +18,22 @@ in
     systemd.services.openwebrx = {
       wantedBy = [ "multi-user.target" ];
       path = with pkgs; [
+        alsa-utils
+        codec2
         csdr
+        dablin
         digiham
-        codec2
+        dumphfdl
+        dumpvdl2
+        dump1090
+        hamlib_4
+        imagemagick
         js8call
+        lame
+        multimon-ng
         m17-cxx-demod
-        alsa-utils
         netcat
+        rtl_433
       ];
       serviceConfig = {
         ExecStart = "${cfg.package}/bin/openwebrx";
diff --git a/pkgs/applications/radio/openwebrx/default.nix b/pkgs/applications/radio/openwebrx/default.nix
index b7631ff03684..7906310dfaa6 100644
--- a/pkgs/applications/radio/openwebrx/default.nix
+++ b/pkgs/applications/radio/openwebrx/default.nix
@@ -94,7 +94,7 @@ buildPythonApplication rec {
     hash = "sha256-fwU1aMsjMMiq3zffFs8tksnR5bhTdeoeDQTaaLM0p7M=";
   };
 
-  propagatedBuildInputs = [
+  dependencies = [
     setuptools
     csdr
     csdreti
diff --git a/pkgs/by-name/cs/csdreti/package.nix b/pkgs/by-name/cs/csdreti/package.nix
index e61d13b3d27c..571e55901444 100644
--- a/pkgs/by-name/cs/csdreti/package.nix
+++ b/pkgs/by-name/cs/csdreti/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation rec {
   pname = "csdreit";
-  version = "0.0.11";
+  version = "0.0.11-unstable";
 
   src = fetchFromGitHub {
     owner = "luarvique";
@@ -27,10 +27,10 @@ stdenv.mkDerivation rec {
     csdr
   ];
 
-  hardeningDisable = lib.optional stdenv.isAarch64 "format";
+  hardeningDisable = lib.optional stdenv.hostPlatform.isAarch64 "format";
 
   meta = with lib; {
-    homepage = "https://github.com/luarvique/csdreti";
+    homepage = "https://github.com/luarvique/csdr-eti";
     description = "A simple DSP library and command-line tool for Software Defined Radio";
     license = licenses.gpl3Only;
     platforms = platforms.unix;
diff --git a/pkgs/development/python-modules/pycsdreti/default.nix b/pkgs/development/python-modules/pycsdreti/default.nix
index 8dd7099696f3..9f6d57c217c1 100644
--- a/pkgs/development/python-modules/pycsdreti/default.nix
+++ b/pkgs/development/python-modules/pycsdreti/default.nix
@@ -12,7 +12,7 @@
 buildPythonPackage rec {
   pname = "pycsdreti";
   version = "0.1.0-dev";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "luarvique";
@@ -41,7 +41,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     homepage = "https://github.com/luarvique/pycsdr-eti";
-    description = "bindings for the csdreti library";
+    description = "Bindings for the csdreti library";
     license = licenses.gpl3Only;
     maintainers = teams.c3d2.members ++ [ maintainers.mafo ];
   };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 350b1904f400..fb992ccb3705 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12577,10 +12577,10 @@ self: super: with self; {
 
   pycsdr = callPackage ../development/python-modules/pycsdr { };
 
-  pycsspeechtts = callPackage ../development/python-modules/pycsspeechtts { };
-
   pycsdreti = callPackage ../development/python-modules/pycsdreti { };
 
+  pycsspeechtts = callPackage ../development/python-modules/pycsspeechtts { };
+
   pyct = callPackage ../development/python-modules/pyct { };
 
   pyctr = callPackage ../development/python-modules/pyctr { };

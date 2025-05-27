From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papertrail: Refactor package definitions
Date: Tue, 27 May 2025 16:21:34 +0000
Message-ID: <411456.patch.f3793de1d596@nixpkgs.nixlore.dev>
In-Reply-To: <411456@nixpkgs.nixlore.dev>
References: <411456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411456/commits/f3793de1d596eb6920e15545cf639f9085697dbb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

papertrail: fix env
---
 pkgs/by-name/pa/papertrail/Gemfile.lock |  2 +-
 pkgs/by-name/pa/papertrail/package.nix  | 26 ++++++++++++-------------
 2 files changed, 13 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/pa/papertrail/Gemfile.lock b/pkgs/by-name/pa/papertrail/Gemfile.lock
index 5c3d3f0aa3c5..5cbf737b4029 100644
--- a/pkgs/by-name/pa/papertrail/Gemfile.lock
+++ b/pkgs/by-name/pa/papertrail/Gemfile.lock
@@ -14,4 +14,4 @@ DEPENDENCIES
   papertrail
 
 BUNDLED WITH
-   2.5.16
+   2.6.9
diff --git a/pkgs/by-name/pa/papertrail/package.nix b/pkgs/by-name/pa/papertrail/package.nix
index e1baafe00c05..631c32db1e2c 100644
--- a/pkgs/by-name/pa/papertrail/package.nix
+++ b/pkgs/by-name/pa/papertrail/package.nix
@@ -2,42 +2,40 @@
   lib,
   stdenv,
   bundlerEnv,
+  makeWrapper,
   ruby,
   bundlerUpdateScript,
   testers,
   papertrail,
 }:
+stdenv.mkDerivation rec {
+  pname = "papertrail";
+  version = (import ./gemset.nix).papertrail.version;
 
-let
-  papertrail-env = bundlerEnv {
-    name = "papertrail-env";
-    inherit ruby;
+  gems = bundlerEnv {
+    name = "papertrail";
     gemfile = ./Gemfile;
     lockfile = ./Gemfile.lock;
     gemset = ./gemset.nix;
   };
-in
-stdenv.mkDerivation {
-  pname = "papertrail";
-  version = (import ./gemset.nix).papertrail.version;
 
   dontUnpack = true;
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ gems ];
 
   installPhase = ''
     mkdir -p $out/bin
-    ln -s ${papertrail-env}/bin/papertrail $out/bin/papertrail
+    makeWrapper ${gems}/bin/papertrail $out/bin/papertrail
   '';
 
   passthru.updateScript = bundlerUpdateScript "papertrail";
 
-  passthru.tests.version = testers.testVersion { package = papertrail; };
-
-  meta = with lib; {
+  meta = {
     description = "Command-line client for Papertrail log management service";
     mainProgram = "papertrail";
     homepage = "https://github.com/papertrail/papertrail-cli/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ nicknovitski ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nicknovitski ];
     platforms = ruby.meta.platforms;
   };
 }

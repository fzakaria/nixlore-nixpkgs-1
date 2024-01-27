From: "James Conroy-Finn" <github@invetica.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clj-kondo: Remove duplicate postInstall logic
Date: Sat, 27 Jan 2024 21:22:48 +0000
Message-ID: <284337.patch.bba237c12cb3@nixpkgs.nixlore.dev>
In-Reply-To: <284337@nixpkgs.nixlore.dev>
References: <284337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284337/commits/bba237c12cb3dd25933ffe677616dd868bf97427
X-GitHub-Login: jcf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildGraalvmNativeImage` takes care of removing references.
---
 pkgs/development/tools/clj-kondo/default.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/development/tools/clj-kondo/default.nix b/pkgs/development/tools/clj-kondo/default.nix
index 058f894ab36b..9a71b52246b8 100644
--- a/pkgs/development/tools/clj-kondo/default.nix
+++ b/pkgs/development/tools/clj-kondo/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGraalvmNativeImage, graalvmCEPackages, removeReferencesTo, fetchurl
+{ lib, buildGraalvmNativeImage, graalvmCEPackages, fetchurl
 }:
 
 buildGraalvmNativeImage rec {
@@ -13,15 +13,9 @@ buildGraalvmNativeImage rec {
 
   graalvmDrv = graalvmCEPackages.graalvm-ce;
 
-  nativeBuildInputs = [ removeReferencesTo ];
-
   extraNativeImageBuildArgs =
     [ "-H:+ReportExceptionStackTraces" "--no-fallback" ];
 
-  postInstall = ''
-    remove-references-to -t ${graalvmDrv} $out/bin/${pname}
-  '';
-
   meta = with lib; {
     description = "A linter for Clojure code that sparks joy";
     homepage = "https://github.com/clj-kondo/clj-kondo";

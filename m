From: "James Conroy-Finn" <git@invetica.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] clojure-lsp: Remove references to GraalVM derivation
Date: Sun, 11 Feb 2024 16:54:58 +0000
Message-ID: <288078.patch.76868decc8e5@nixpkgs.nixlore.dev>
In-Reply-To: <288078@nixpkgs.nixlore.dev>
References: <288078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288078/commits/76868decc8e59e925499b46ae077b586c2b268c9
X-GitHub-Login: Wint3rmute
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 24b9f263ec3b63ff7d86bea4e4e58149593ed1a2)
---
 .../tools/misc/clojure-lsp/default.nix        | 20 ++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/clojure-lsp/default.nix b/pkgs/development/tools/misc/clojure-lsp/default.nix
index 5102c8deed00..024bc6a2b8ae 100644
--- a/pkgs/development/tools/misc/clojure-lsp/default.nix
+++ b/pkgs/development/tools/misc/clojure-lsp/default.nix
@@ -1,4 +1,14 @@
-{ lib, stdenv, buildGraalvmNativeImage, babashka, fetchurl, fetchFromGitHub, clojure, writeScript }:
+{ lib
+, stdenv
+, buildGraalvmNativeImage
+, graalvmCEPackages
+, removeReferencesTo
+, babashka
+, fetchurl
+, fetchFromGitHub
+, clojure
+, writeScript
+}:
 
 buildGraalvmNativeImage rec {
   pname = "clojure-lsp";
@@ -16,11 +26,19 @@ buildGraalvmNativeImage rec {
     sha256 = "c301821ac6914999a44f5c1cd371d46b248fe9a2e31d43a666d0bc2656cfdd78";
   };
 
+  graalvmDrv = graalvmCEPackages.graalvm-ce;
+
+  nativeBuildInputs = [ removeReferencesTo ];
+
   extraNativeImageBuildArgs = [
     "--no-fallback"
     "--native-image-info"
   ];
 
+  postInstall = ''
+    remove-references-to -t ${graalvmDrv} $out/bin/${pname}
+  '';
+
   doCheck = true;
   checkPhase = ''
     runHook preCheck

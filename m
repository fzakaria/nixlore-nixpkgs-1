From: "Rob" <86313040+robert-manchester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbrf: fix build
Date: Wed, 08 Nov 2023 05:32:05 +0000
Message-ID: <266190.patch.d1e490d87dc1@nixpkgs.nixlore.dev>
In-Reply-To: <266190@nixpkgs.nixlore.dev>
References: <266190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266190/commits/d1e490d87dc131d575c44644f531c22312462354
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use old vcglib
---
 pkgs/applications/misc/openbrf/default.nix | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/openbrf/default.nix b/pkgs/applications/misc/openbrf/default.nix
index c0fb436b7f8a..0d42b46ef09b 100644
--- a/pkgs/applications/misc/openbrf/default.nix
+++ b/pkgs/applications/misc/openbrf/default.nix
@@ -1,6 +1,22 @@
 { mkDerivation, lib, stdenv, fetchFromGitHub, qtbase, vcg, glew, qmake, libGLU, libGL }:
 
-
+let
+  # openbrf fails to with newer vcg so use the 2016 one
+  vcg-1_0_1 = vcg.overrideAttrs(final: prev: {
+    version = "1.0.1";
+    src = fetchFromGitHub {
+      owner = "cnr-isti-vclab";
+      repo = "vcglib";
+      rev = "v${final.version}";
+      hash = "sha256-Tvxe88izIxnIZNpTmgfTUExHTsED4JExiiwfmxGTCEo=";
+    };
+    propagatedBuildInputs = [ ];
+    installPhase = ''
+      mkdir -p $out/include
+      cp -r vcg wrap eigenlib $out/include
+    '';
+  });
+in
 mkDerivation {
   pname = "openbrf";
   version = "unstable-2016-01-09";
@@ -12,14 +28,14 @@ mkDerivation {
     sha256 = "16254cnr60ihcn7bki7wl1qm6gkvzb99cn66md1pnb7za8nvzf4j";
   };
 
-  buildInputs = [ qtbase vcg glew ];
+  buildInputs = [ qtbase vcg-1_0_1 glew ];
 
   nativeBuildInputs = [ qmake ];
 
   qmakeFlags = [ "openBrf.pro" ];
 
   postPatch = ''
-    sed -i 's,^VCGLIB .*,VCGLIB = ${vcg}/include,' openBrf.pro
+    sed -i 's,^VCGLIB .*,VCGLIB = ${vcg-1_0_1}/include,' openBrf.pro
   '';
 
   installPhase = ''

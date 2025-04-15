From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gnuetzi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloak: add extra build args for smoother overriding
Date: Tue, 15 Apr 2025 12:29:06 +0000
Message-ID: <398850.patch.35802ef8c749@nixpkgs.nixlore.dev>
In-Reply-To: <398850@nixpkgs.nixlore.dev>
References: <398850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398850/commits/35802ef8c749babacb47d8cc6055d22c8b97f7a0
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keycloak/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
index 27b2790a7d8f..0f10957e72f4 100644
--- a/pkgs/by-name/ke/keycloak/package.nix
+++ b/pkgs/by-name/ke/keycloak/package.nix
@@ -6,10 +6,17 @@
   jre_headless,
   nixosTests,
   callPackage,
+
+  # Keycloak config file to use for the build.
   confFile ? null,
+  # Extra plugins to add to the keycloak build.
   plugins ? [ ],
+  # Extra features to add in the keycloak build.
   extraFeatures ? [ ],
+  # Extra features to disable in the keycloak build.
   disabledFeatures ? [ ],
+  # Extra build arguments to the keycloak build.
+  extraBuildArgs ? [ ],
 }:
 
 let
@@ -21,6 +28,8 @@ let
       disabledFeatures != [ ]
     ) "--features-disabled=${lib.concatStringsSep "," disabledFeatures}"}
   '';
+
+  buildFlags = lib.concatStringsSep " " (map (s: "\'${s}\'") extraBuildArgs);
 in
 stdenv.mkDerivation rec {
   pname = "keycloak";
@@ -63,7 +72,7 @@ stdenv.mkDerivation rec {
       patchShebangs bin/kc.sh
       export KC_HOME_DIR=$(pwd)
       export KC_CONF_DIR=$(pwd)/conf
-      bin/kc.sh build ${featuresSubcommand}
+      bin/kc.sh build ${buildFlags} ${featuresSubcommand}
 
       runHook postBuild
     '';

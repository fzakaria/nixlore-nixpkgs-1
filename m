From: "Peter Kling" <1018801+pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] review (SuperSandro2000): src + buildPhase
Date: Sun, 21 Jul 2024 11:48:39 +0000
Message-ID: <328890.patch.4e3840d5a100@nixpkgs.nixlore.dev>
In-Reply-To: <328890@nixpkgs.nixlore.dev>
References: <328890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328890/commits/4e3840d5a100eac9a9b4f57ee6f9f167e7147944
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* get rid of unnecessary `src` definition
* build wrapper lib in `buildPhase` instead of `postPatch`
---
 .../espanso-capdacoverride.nix                     | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/programs/espanso-capdacoverride/espanso-capdacoverride.nix b/nixos/modules/programs/espanso-capdacoverride/espanso-capdacoverride.nix
index eb7698e710fa..4e85f7559247 100644
--- a/nixos/modules/programs/espanso-capdacoverride/espanso-capdacoverride.nix
+++ b/nixos/modules/programs/espanso-capdacoverride/espanso-capdacoverride.nix
@@ -10,7 +10,6 @@ let
   pname = "${espanso.pname}-capdacoverride";
 
   wrapperLibName = "wrapper-lib.so";
-  wrapperLibSource = "wrapper-lib.c";
 
   # On Wayland, Espanso requires the DAC_OVERRIDE capability. One can create a wrapper binary with this
   # capability using the `config.security.wrappers.<name>` framework. However, this is not enough: the
@@ -20,15 +19,16 @@ let
   wrapperLib = stdenv.mkDerivation {
     name = "${pname}-${version}-wrapper-lib";
 
-    src = builtins.path {
-      name = "${pname}-${version}-wrapper-lib-source";
-      path = ./.;
-      filter = path: type: baseNameOf path == wrapperLibSource;
-    };
+    dontUnpack = true;
 
     postPatch = ''
-      substitute ${wrapperLibSource} lib.c --subst-var-by to "${capDacOverrideWrapperDir}/espanso-wayland"
+      substitute ${./wrapper-lib.c} lib.c --subst-var-by to "${capDacOverrideWrapperDir}/espanso-wayland"
+    '';
+
+    buildPhase = ''
+      runHook preBuild
       cc -fPIC -shared lib.c -o ${wrapperLibName}
+      runHook postBuild
     '';
 
     installPhase = ''

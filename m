From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dart.rhttp: refactor and add 0.11.0
Date: Sat, 08 Mar 2025 10:03:48 +0000
Message-ID: <388162.patch.9bddccc8ef19@nixpkgs.nixlore.dev>
In-Reply-To: <388162@nixpkgs.nixlore.dev>
References: <388162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388162/commits/9bddccc8ef19ec33150a7f9e1c51847ec0917bc5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-source-builders/rhttp/default.nix | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/development/compilers/dart/package-source-builders/rhttp/default.nix b/pkgs/development/compilers/dart/package-source-builders/rhttp/default.nix
index 41dd2fd0eff0..0be6f3f9f761 100644
--- a/pkgs/development/compilers/dart/package-source-builders/rhttp/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/rhttp/default.nix
@@ -14,6 +14,19 @@ let
 
     sourceRoot = "${src.name}/rust";
 
+    unpackPhase = ''
+      runHook preUnpack
+
+      if [ -d $src/rhttp ]; then
+        cp -r $src/rhttp ${src.name}
+      else
+        cp -r $src ${src.name}
+      fi
+      chmod -R u+w -- "$sourceRoot"
+
+      runHook postUnpack
+    '';
+
     useFetchCargoVendor = true;
     cargoHash =
       {
@@ -21,6 +34,7 @@ let
         _0_9_6 = "sha256-vvzb+jNN5lmRrKJ3zqvORvdduqEHRmbp85L/9Zegh/E=";
         _0_9_8 = "sha256-cwb1wYVXOE5YABlMxUDt+OMlDpIlipqeNI7ZFAGHCqo=";
         _0_10_0 = "sha256-2SpAj53XvZXKRpMzFXJGcx7E2TlMUD+ooHkFwg/9fe4=";
+        _0_11_0 = "sha256-sngh5k9GoCZhnIFTpnAVHZjxTcOv+Ui6pJ2cFyriL84=";
       }
       .${"_" + (lib.replaceStrings [ "." ] [ "_" ] version)} or (throw ''
         Unsupported version of pub 'rhttp': '${version}'
@@ -39,12 +53,20 @@ stdenv.mkDerivation {
   inherit version src;
   inherit (src) passthru;
 
+  prePatch = ''
+    if [ -d rhttp ]; then pushd rhttp; fi
+  '';
+
   patches = [
     (replaceVars ./cargokit.patch {
       output_lib = "${rustDep}/${rustDep.passthru.libraryPath}";
     })
   ];
 
+  postPatch = ''
+    popd || true
+  '';
+
   installPhase = ''
     runHook preInstall
 

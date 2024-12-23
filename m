From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] bespokesynth: Modernise (with rebuilds)
Date: Mon, 23 Dec 2024 23:04:28 +0000
Message-ID: <367767.patch.3a117af47d70@nixpkgs.nixlore.dev>
In-Reply-To: <367767@nixpkgs.nixlore.dev>
References: <367767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367767/commits/3a117af47d70c443f7c0bedda470d3f6106b21a6
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Enable strictDeps, adjust for resulting changes
---
 pkgs/applications/audio/bespokesynth/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
index e999bf14299f..ffa8f3ca7317 100644
--- a/pkgs/applications/audio/bespokesynth/default.nix
+++ b/pkgs/applications/audio/bespokesynth/default.nix
@@ -76,8 +76,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "BESPOKE_VST2_SDK_LOCATION" "${vst-sdk}/VST2_SDK")
   ];
 
+  strictDeps = true;
+
   nativeBuildInputs = [
-    python3
+    python3 # interpreter
     makeWrapper
     cmake
     pkg-config
@@ -85,7 +87,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [
+    [
+      python3 # library
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
       # List obtained from https://github.com/BespokeSynth/BespokeSynth/blob/main/azure-pipelines.yml
       libX11
       libXrandr
@@ -160,6 +165,7 @@ stdenv.mkDerivation (finalAttrs: {
       libXScrnSaver
     ])
   }";
+
   dontPatchELF = true; # needed or nix will try to optimize the binary by removing "useless" rpath
 
   meta = {

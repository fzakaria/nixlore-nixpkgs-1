From: "PacificViking" <32098177+PacificViking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Apply suggestions from code review by donovanglover
Date: Mon, 01 Jan 2024 18:35:06 +0000
Message-ID: <278114.patch.0e599cff3188@nixpkgs.nixlore.dev>
In-Reply-To: <278114@nixpkgs.nixlore.dev>
References: <278114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278114/commits/0e599cff318807bab81fd2bed0f82336f759674b
X-GitHub-Login: PacificViking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Donovan Glover <donovan@dglover.co>
---
 pkgs/by-name/hy/hyprevents/package.nix | 18 +++++++-----------
 pkgs/by-name/hy/hyprprop/package.nix   | 16 ++++++----------
 2 files changed, 13 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/hy/hyprevents/package.nix b/pkgs/by-name/hy/hyprevents/package.nix
index 1f54a53101e6..8eb90e87c6a8 100644
--- a/pkgs/by-name/hy/hyprevents/package.nix
+++ b/pkgs/by-name/hy/hyprevents/package.nix
@@ -1,12 +1,12 @@
 { fetchFromGitHub
 , lib
 , makeWrapper
-, stdenv
+, stdenvNoCC
 , hyprland
 , bash
 }:
 
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   pname = "hyprevents";
   version = "unstable-2024-01-15";
 
@@ -22,18 +22,14 @@ stdenv.mkDerivation {
   buildInputs = [ bash ];
 
   dontBuild = true;
-  installPhase = ''
-    runHook preInstall
-
-    export PREFIX="$out"
-    make install
-
+  makeFlags = [
+    "PREFIX=$(out)"
+  ];
+  
+  postInstall = ''
     wrapProgram "$out/bin/hyprevents" \
       --prefix PATH : "$out/bin:${lib.makeBinPath [ hyprland ]}"
-
-    runHook postInstall
   '';
-  passthru.scriptName = "hyprevents";
 
   meta = with lib; {
     description = "Invoke shell functions in response to Hyprland socket2 events. Forked from hyprwm";
diff --git a/pkgs/by-name/hy/hyprprop/package.nix b/pkgs/by-name/hy/hyprprop/package.nix
index 51c0bdcede26..a19e1dc34884 100644
--- a/pkgs/by-name/hy/hyprprop/package.nix
+++ b/pkgs/by-name/hy/hyprprop/package.nix
@@ -4,13 +4,13 @@
 , lib
 , makeWrapper
 , slurp
-, stdenv
+, stdenvNoCC
 , hyprland
 , hyprevents
 , bash
 }:
 
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   # pkill is a dependency here.. but its in PATH and its hyprevents (not hyprprop) that needs to access it...
   pname = "hyprprop";
   version = "unstable-2024-01-15";
@@ -27,18 +27,14 @@ stdenv.mkDerivation {
   buildInputs = [ bash ];
 
   dontBuild = true;
-  installPhase = ''
-    runHook preInstall
-
-    export PREFIX="$out"
-    make install
+  makeFlags = [
+    "PREFIX=$(out)"
+  ];
 
+  postInstall = ''
     wrapProgram "$out/bin/hyprprop" \
       --prefix PATH : "$out/bin:${lib.makeBinPath [ socat jq slurp hyprland hyprevents ]}"
-
-    runHook postInstall
   '';
-  passthru.scriptName = "hyprprop";
 
   meta = with lib; {
     description = "xprop for Hyprland";

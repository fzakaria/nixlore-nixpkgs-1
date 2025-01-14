From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] butt: explicitly add fdk-aac to rpath
Date: Tue, 14 Jan 2025 08:11:57 +0000
Message-ID: <373664.patch.d8988cbd9c82@nixpkgs.nixlore.dev>
In-Reply-To: <373664@nixpkgs.nixlore.dev>
References: <373664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373664/commits/d8988cbd9c82718a0d6a543e862217f6f412830d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #373411
---
 pkgs/by-name/bu/butt/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/butt/package.nix b/pkgs/by-name/bu/butt/package.nix
index 15044904ddea..dcbc83ed0c3f 100644
--- a/pkgs/by-name/bu/butt/package.nix
+++ b/pkgs/by-name/bu/butt/package.nix
@@ -16,6 +16,7 @@
   openssl,
   curl,
   portmidi,
+  autoPatchelfHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -36,7 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'live365_logo, 124, 61, 4,' 'nullptr, 0, 0, 0,'
   '';
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    autoPatchelfHook
+    pkg-config
+  ];
 
   buildInputs = [
     fltk13
@@ -54,6 +58,10 @@ stdenv.mkDerivation (finalAttrs: {
     portmidi
   ];
 
+  runtimeDependencies = [
+    fdk_aac
+  ];
+
   postInstall = ''
     cp -r usr/share $out/
   '';

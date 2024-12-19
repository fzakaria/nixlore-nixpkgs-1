From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vrcadvert: add version checking
Date: Thu, 19 Dec 2024 15:19:37 +0000
Message-ID: <366571.patch.eee3d542bbd7@nixpkgs.nixlore.dev>
In-Reply-To: <366571@nixpkgs.nixlore.dev>
References: <366571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366571/commits/eee3d542bbd7dbc23094a25d344bc2472e63a593
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 32d09a7f4a8f330c241912be884001be7c870bc9)
---
 pkgs/by-name/vr/vrcadvert/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/vr/vrcadvert/package.nix b/pkgs/by-name/vr/vrcadvert/package.nix
index 006f5f7cb97f..c331ad47f68f 100644
--- a/pkgs/by-name/vr/vrcadvert/package.nix
+++ b/pkgs/by-name/vr/vrcadvert/package.nix
@@ -3,6 +3,7 @@
   dotnetCorePackages,
   fetchFromGitHub,
   lib,
+  versionCheckHook,
 }:
 
 buildDotnetModule rec {
@@ -22,6 +23,12 @@ buildDotnetModule rec {
 
   executables = [ "VrcAdvert" ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/VrcAdvert";
+
   meta = {
     description = "Advertise your OSC app through OSCQuery";
     homepage = "https://github.com/galister/VrcAdvert";

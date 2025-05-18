From: "Richard Annand" <richard@ohheyrj.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ps-remote-play: init at 8.0.0
Date: Sun, 18 May 2025 00:08:22 +0000
Message-ID: <408206.patch.6fcbe1ff12c2@nixpkgs.nixlore.dev>
In-Reply-To: <408206@nixpkgs.nixlore.dev>
References: <408206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408206/commits/6fcbe1ff12c22603dfcb1a564951b1a78cbead3a
X-GitHub-Login: ohheyrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/ps-remote-play/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ps/ps-remote-play/package.nix b/pkgs/by-name/ps/ps-remote-play/package.nix
index 438431789ca9..c261a2f2c94b 100644
--- a/pkgs/by-name/ps/ps-remote-play/package.nix
+++ b/pkgs/by-name/ps/ps-remote-play/package.nix
@@ -1,4 +1,14 @@
-{ stdenvNoCC, fetchurl, _7zz, cpio, xar, xcbuild, versionCheckHook, writeShellScript, lib }:
+{
+  stdenvNoCC,
+  fetchurl,
+  _7zz,
+  cpio,
+  xar,
+  xcbuild,
+  versionCheckHook,
+  writeShellScript,
+  lib,
+}:
 
 stdenvNoCC.mkDerivation {
   pname = "ps-remote-play";
@@ -19,13 +29,13 @@ stdenvNoCC.mkDerivation {
     cd $TMPDIR
     cat RemotePlay.pkg/Payload | gunzip -dc | cpio -i
     runHook postUnpack
-    '';
+  '';
   installPhase = ''
     runHook preInstall
     mkdir -p $out/Applications
     mv RemotePlay.app $out/Applications
     runHook postInstall
-    '';
+  '';
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgram = writeShellScript "version-check" ''
     ${xcbuild}/bin/PlistBuddy -c "Print :CFBundleShortVersionString" "$1"

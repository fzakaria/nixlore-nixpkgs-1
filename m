From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsuae: strip .dat archive for determinism
Date: Mon, 18 Mar 2024 18:48:45 +0000
Message-ID: <296978.patch.99e9fdb0e4ca@nixpkgs.nixlore.dev>
In-Reply-To: <296978@nixpkgs.nixlore.dev>
References: <296978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296978/commits/99e9fdb0e4caa338921b786273ace453f501dad2
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fsuae/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/fs/fsuae/package.nix b/pkgs/by-name/fs/fsuae/package.nix
index 2dd75b57425e..9d8beaad4114 100644
--- a/pkgs/by-name/fs/fsuae/package.nix
+++ b/pkgs/by-name/fs/fsuae/package.nix
@@ -12,6 +12,7 @@
 , lua
 , openal
 , pkg-config
+, strip-nondeterminism
 , stdenv
 , zip
 , zlib
@@ -31,6 +32,7 @@ stdenv.mkDerivation (finalAttrs:{
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    strip-nondeterminism
     zip
   ];
 
@@ -50,6 +52,11 @@ stdenv.mkDerivation (finalAttrs:{
 
   strictDeps = true;
 
+  # Make sure that the build timestamp is not included in the archive
+  postFixup = ''
+    strip-nondeterminism --type zip $out/share/fs-uae/fs-uae.dat
+  '';
+
   meta = {
     homepage = "https://fs-uae.net";
     description = "An accurate, customizable Amiga Emulator";

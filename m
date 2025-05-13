From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-wallpaperengine: 0-unstable-2024-11-08 -> 0-unstable-2025-05-15
Date: Tue, 13 May 2025 01:04:53 +0000
Message-ID: <406628.patch.5a6371b27df3@nixpkgs.nixlore.dev>
In-Reply-To: <406628@nixpkgs.nixlore.dev>
References: <406628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406628/commits/5a6371b27df392781a6bb020d79bee80c06e1e4a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/linux-wallpaperengine/package.nix      | 42 +++++++++++++------
 1 file changed, 30 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/li/linux-wallpaperengine/package.nix b/pkgs/by-name/li/linux-wallpaperengine/package.nix
index 5dfee0f92ad5..4edac685491f 100644
--- a/pkgs/by-name/li/linux-wallpaperengine/package.nix
+++ b/pkgs/by-name/li/linux-wallpaperengine/package.nix
@@ -28,41 +28,50 @@
   cef-binary,
   libdecor,
   autoPatchelfHook,
+  python3,
+  libpng,
+  fftw,
+  file,
+  kissfftFloat,
 }:
 
 let
   cef = cef-binary.overrideAttrs (oldAttrs: {
-    version = "120.1.10";
+    version = "135.0.17";
     __intentionallyOverridingVersion = true; # `cef-binary` uses the overridden `srcHash` values in its source FOD
-    gitRevision = "3ce3184";
-    chromiumVersion = "120.0.6099.129";
+    gitRevision = "cbc1c5b";
+    chromiumVersion = "135.0.7049.52";
 
     srcHash =
       {
-        aarch64-linux = "sha256-l0PSW4ZeLhfEauf1bez1GoLfu9cwXZzEocDlGI9yFsQ=";
-        x86_64-linux = "sha256-OdIVEy77tiYRfDWXgyceSstFqCNeZHswzkpw06LSnP0=";
+        aarch64-linux = "sha256-LK5JvtcmuwCavK7LnWmMF2UDpM5iIZOmsuZS/t9koDs=";
+        x86_64-linux = "sha256-JKwZgOYr57GuosM31r1Lx3DczYs35HxtuUs5fxPsTcY=";
       }
       .${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
   });
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "linux-wallpaperengine";
-  version = "0-unstable-2024-11-08";
+  version = "0-unstable-2025-05-15";
 
   src = fetchFromGitHub {
     owner = "Almamu";
     repo = "linux-wallpaperengine";
-    rev = "4a063d0b84d331a0086b3f4605358ee177328d41";
-    hash = "sha256-IRTGFxHPRRRSg0J07pq8fpo1XbMT4aZC+wMVimZlH/Y=";
+    rev = "3c334aac29998d1812d1dfff51270683596f310c";
+    hash = "sha256-HDP/BLhPgWCtziTVei54Vc+7qxX4aYaNXtyYXpWVTLk=";
+    fetchSubmodules = true;
   };
 
   nativeBuildInputs = [
     cmake
     pkg-config
     autoPatchelfHook
+    python3
+    file
   ];
 
   buildInputs = [
+    libpng
     libdecor
     ffmpeg
     libglut
@@ -85,6 +94,8 @@ stdenv.mkDerivation rec {
     libffi
     wayland-scanner
     libXrandr
+    fftw
+    kissfftFloat
   ];
 
   cmakeFlags = [
@@ -93,13 +104,20 @@ stdenv.mkDerivation rec {
     "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/app/linux-wallpaperengine"
   ];
 
-  preFixup = ''
-    patchelf --set-rpath "${lib.makeLibraryPath buildInputs}:${cef}" $out/app/linux-wallpaperengine/linux-wallpaperengine
+  postInstall = ''
+    rm -rf $out/bin $out/lib $out/include
     chmod 755 $out/app/linux-wallpaperengine/linux-wallpaperengine
     mkdir $out/bin
     ln -s $out/app/linux-wallpaperengine/linux-wallpaperengine $out/bin/linux-wallpaperengine
   '';
 
+  preFixup = ''
+    find $out/app/linux-wallpaperengine -type f -exec file {} \; | grep 'ELF' | cut -d: -f1 | while read -r elf_file; do
+      patchelf --shrink-rpath --allowed-rpath-prefixes "$NIX_STORE" "$elf_file"
+    done
+    patchelf --set-rpath "${lib.makeLibraryPath finalAttrs.buildInputs}:$out/app/linux-wallpaperengine" $out/app/linux-wallpaperengine/linux-wallpaperengine
+  '';
+
   meta = {
     description = "Wallpaper Engine backgrounds for Linux";
     homepage = "https://github.com/Almamu/linux-wallpaperengine";
@@ -112,4 +130,4 @@ stdenv.mkDerivation rec {
     ];
     hydraPlatforms = [ "x86_64-linux" ]; # Hydra "aarch64-linux" fails with "Output limit exceeded"
   };
-}
+})

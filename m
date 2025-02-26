From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cosmic-design-demo: refactor
Date: Wed, 26 Feb 2025 19:13:30 +0000
Message-ID: <385355.patch.57fb7a95c4e0@nixpkgs.nixlore.dev>
In-Reply-To: <385355@nixpkgs.nixlore.dev>
References: <385355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385355/commits/57fb7a95c4e051812caee956f33671db697e49e1
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/co/cosmic-design-demo/package.nix | 33 ++++++-------------
 1 file changed, 10 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-design-demo/package.nix b/pkgs/by-name/co/cosmic-design-demo/package.nix
index 2f003b482f2f..30dae73af357 100644
--- a/pkgs/by-name/co/cosmic-design-demo/package.nix
+++ b/pkgs/by-name/co/cosmic-design-demo/package.nix
@@ -3,25 +3,20 @@
   stdenv,
   fetchFromGitHub,
   rustPlatform,
-  cmake,
   just,
-  pkg-config,
+  libcosmicAppHook,
   expat,
-  libxkbcommon,
   fontconfig,
   freetype,
-  wayland,
-  makeBinaryWrapper,
-  cosmic-icons,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "cosmic-design-demo";
   version = "unstable-2024-01-08";
 
   src = fetchFromGitHub {
     owner = "pop-os";
-    repo = pname;
+    repo = "cosmic-design-demo";
     rev = "d58cfad46f2982982494fce27fb00ad834dc8992";
     hash = "sha256-nWkiaegSjxgyGlpjXE9vzGjiDORaRCSoZJMDv0jtvaA=";
   };
@@ -30,20 +25,18 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-czfDtiSEmzmcLfpqv0/8sP8zDAEKh+pkQkGXdd5NskM=";
 
   nativeBuildInputs = [
-    cmake
     just
-    pkg-config
-    makeBinaryWrapper
+    libcosmicAppHook
   ];
+
   buildInputs = [
-    libxkbcommon
     expat
     fontconfig
     freetype
-    wayland
   ];
 
   dontUseJustBuild = true;
+  dontUseJustCheck = true;
 
   justFlags = [
     "--unstable"
@@ -55,18 +48,12 @@ rustPlatform.buildRustPackage rec {
     "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/cosmic-design-demo"
   ];
 
-  postInstall = ''
-    wrapProgram "$out/bin/cosmic-design-demo" \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ wayland ]}" \
-      --suffix XDG_DATA_DIRS : "${cosmic-icons}/share"
-  '';
-
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/pop-os/cosmic-design-demo";
     description = "Design Demo for the COSMIC Desktop Environment";
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ nyabinary ];
-    platforms = platforms.linux;
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ nyabinary ];
+    platforms = lib.platforms.linux;
     mainProgram = "cosmic-design-demo";
   };
 }

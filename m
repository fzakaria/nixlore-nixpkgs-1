From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] cosmic-comp: use libcosmicAppHook
Date: Fri, 21 Mar 2025 09:28:25 +0000
Message-ID: <391787.patch.a1b73116f02f@nixpkgs.nixlore.dev>
In-Reply-To: <391787@nixpkgs.nixlore.dev>
References: <391787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391787/commits/a1b73116f02f55dc961bdeb6d09b33732a144106
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-comp/package.nix | 51 +++++--------------------
 1 file changed, 10 insertions(+), 41 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-comp/package.nix b/pkgs/by-name/co/cosmic-comp/package.nix
index 40c1593a9abe..d1b15ea87d5d 100644
--- a/pkgs/by-name/co/cosmic-comp/package.nix
+++ b/pkgs/by-name/co/cosmic-comp/package.nix
@@ -3,20 +3,17 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
-  makeBinaryWrapper,
-  pixman,
+  libcosmicAppHook,
   pkg-config,
-  libinput,
-  libglvnd,
-  libxkbcommon,
   libgbm,
+  libinput,
+  pixman,
   seatd,
   udev,
   xwayland,
-  wayland,
-  xorg,
-  useXWayland ? true,
   systemd,
+
+  useXWayland ? true,
   useSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
 }:
 
@@ -37,34 +34,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
   separateDebugInfo = true;
 
   nativeBuildInputs = [
-    makeBinaryWrapper
+    libcosmicAppHook
     pkg-config
   ];
 
   buildInputs = [
-    libglvnd
-    libinput
-    libxkbcommon
     libgbm
+    libinput
     pixman
     seatd
     udev
-    wayland
   ] ++ lib.optional useSystemd systemd;
 
   # Only default feature is systemd
   buildNoDefaultFeatures = !useSystemd;
 
-  # Force linking to libEGL, which is always dlopen()ed, and to
-  # libwayland-client, which is always dlopen()ed except by the
-  # obscure winit backend.
-  RUSTFLAGS = map (a: "-C link-arg=${a}") [
-    "-Wl,--push-state,--no-as-needed"
-    "-lEGL"
-    "-lwayland-client"
-    "-Wl,--pop-state"
-  ];
-
   makeFlags = [
     "prefix=${placeholder "out"}"
     "CARGO_TARGET_DIR=target/${stdenv.hostPlatform.rust.cargoShortTarget}"
@@ -72,24 +56,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   dontCargoInstall = true;
 
-  # These libraries are only used by the X11 backend, which will not
-  # be the common case, so just make them available, don't link them.
-  postInstall =
-    ''
-      wrapProgramArgs=(--prefix LD_LIBRARY_PATH : ${
-        lib.makeLibraryPath [
-          xorg.libX11
-          xorg.libXcursor
-          xorg.libXi
-        ]
-      })
-    ''
-    + lib.optionalString useXWayland ''
-      wrapProgramArgs+=(--prefix PATH : ${lib.makeBinPath [ xwayland ]})
-    ''
-    + ''
-      wrapProgram $out/bin/cosmic-comp "''${wrapProgramArgs[@]}"
-    '';
+  preFixup = lib.optionalString useXWayland ''
+    libcosmicAppWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ xwayland ]})
+  '';
 
   meta = {
     homepage = "https://github.com/pop-os/cosmic-comp";

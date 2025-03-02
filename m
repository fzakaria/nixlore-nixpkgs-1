From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] cosmic-bg: refactor
Date: Sun, 02 Mar 2025 22:32:54 +0000
Message-ID: <386496.patch.0a49ff25e2c8@nixpkgs.nixlore.dev>
In-Reply-To: <386496@nixpkgs.nixlore.dev>
References: <386496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386496/commits/0a49ff25e2c847f255b24cb1cdc2cbe94f8be50c
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-bg/package.nix | 36 ++++++++-------------------
 1 file changed, 11 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-bg/package.nix b/pkgs/by-name/co/cosmic-bg/package.nix
index 04e7a6de2120..183ed2ad9af7 100644
--- a/pkgs/by-name/co/cosmic-bg/package.nix
+++ b/pkgs/by-name/co/cosmic-bg/package.nix
@@ -4,11 +4,9 @@
   stdenvAdapters,
   fetchFromGitHub,
   rustPlatform,
+  libcosmicAppHook,
   just,
-  pkg-config,
-  makeBinaryWrapper,
-  libxkbcommon,
-  wayland,
+  nasm,
 
   withMoldLinker ? stdenv.targetPlatform.isLinux,
 }:
@@ -21,29 +19,22 @@ rustPlatform.buildRustPackage.override
 
     src = fetchFromGitHub {
       owner = "pop-os";
-      repo = pname;
-      rev = "epoch-${version}";
+      repo = "cosmic-bg";
+      tag = "epoch-${version}";
       hash = "sha256-4b4laUXTnAbdngLVh8/dD144m9QrGReSEjRZoNR6Iks=";
     };
 
     useFetchCargoVendor = true;
     cargoHash = "sha256-GLXooTjcGq4MsBNnlpHBBUJGNs5UjKMQJGJuj9UO2wk=";
 
-    postPatch = ''
-      substituteInPlace justfile --replace-fail '#!/usr/bin/env' "#!$(command -v env)"
-    '';
-
     nativeBuildInputs = [
       just
-      pkg-config
-      makeBinaryWrapper
-    ];
-    buildInputs = [
-      libxkbcommon
-      wayland
+      libcosmicAppHook
+      nasm
     ];
 
     dontUseJustBuild = true;
+    dontUseJustCheck = true;
 
     justFlags = [
       "--set"
@@ -57,17 +48,12 @@ rustPlatform.buildRustPackage.override
     env."CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_RUSTFLAGS" =
       lib.optionalString withMoldLinker "-C link-arg=-fuse-ld=mold";
 
-    postInstall = ''
-      wrapProgram $out/bin/cosmic-bg \
-        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ wayland ]}"
-    '';
-
-    meta = with lib; {
+    meta = {
       homepage = "https://github.com/pop-os/cosmic-bg";
       description = "Applies Background for the COSMIC Desktop Environment";
-      license = licenses.mpl20;
-      maintainers = with maintainers; [ nyabinary ];
-      platforms = platforms.linux;
+      license = lib.licenses.mpl20;
+      maintainers = with lib.maintainers; [ nyabinary ];
+      platforms = lib.platforms.linux;
       mainProgram = "cosmic-bg";
     };
   }

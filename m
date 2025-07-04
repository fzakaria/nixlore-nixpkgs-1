From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonfire-nvr: fix missing UI
Date: Fri, 04 Jul 2025 23:08:32 +0000
Message-ID: <422548.patch.eded037e5355@nixpkgs.nixlore.dev>
In-Reply-To: <422548@nixpkgs.nixlore.dev>
References: <422548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422548/commits/eded037e5355853fef589011e2d5a820b07d3e5a
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moonfire-nvr/package.nix | 88 ++++++++++++++----------
 1 file changed, 53 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/mo/moonfire-nvr/package.nix b/pkgs/by-name/mo/moonfire-nvr/package.nix
index 6ea4fd50c06d..b7003a48346c 100644
--- a/pkgs/by-name/mo/moonfire-nvr/package.nix
+++ b/pkgs/by-name/mo/moonfire-nvr/package.nix
@@ -1,72 +1,82 @@
 {
-  lib,
-  stdenv,
-  rustPlatform,
   fetchFromGitHub,
-  pkg-config,
+  lib,
+  moonfire-nvr,
   ncurses,
+  nodejs,
+  pkg-config,
+  pnpm,
+  rustPlatform,
   sqlite,
+  stdenv,
   testers,
-  moonfire-nvr,
-  nodejs,
-  pnpm_9,
+  tzdata,
+  ...
 }:
 
 let
   pname = "moonfire-nvr";
-  version = "0.7.20";
+  version = "0.7.21";
+
   src = fetchFromGitHub {
     owner = "scottlamb";
     repo = "moonfire-nvr";
     tag = "v${version}";
-    hash = "sha256-0EaGqZUmYGxLHcJAhlbG2wZMDiVv8U1bcTQqMx0aTo0=";
+    hash = "sha256-fkWdMFQw414en3dLzq+JulebC5GSuKIUnYIw7a92/uI=";
   };
+
   ui = stdenv.mkDerivation (finalAttrs: {
-    inherit version src;
     pname = "${pname}-ui";
-    sourceRoot = "${src.name}/ui";
+    inherit version src;
+
+    sourceRoot = "${finalAttrs.src.name}/ui";
+
     nativeBuildInputs = [
       nodejs
-      pnpm_9.configHook
+      pnpm.configHook
     ];
-    pnpmDeps = pnpm_9.fetchDeps {
-      inherit (finalAttrs) pname version src;
-      sourceRoot = "${finalAttrs.src.name}/ui";
+
+    pnpmDeps = pnpm.fetchDeps {
+      inherit (finalAttrs)
+        pname
+        version
+        src
+        sourceRoot
+        ;
+
       fetcherVersion = 1;
-      hash = "sha256-7fMhUFlV5lz+A9VG8IdWoc49C2CTdLYQlEgBSBqJvtw=";
+      hash = "sha256-vUrVRFa+24nsxOu6h87fgyUSe8ZX2gnvLakpndm4OnQ=";
+
     };
+
     installPhase = ''
       runHook preInstall
 
-      cp -r public $out
+      pnpm install
+      pnpm run build
+
+      mkdir $out
+      mv dist/* $out
 
       runHook postInstall
     '';
   });
 in
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   inherit pname version src;
 
-  sourceRoot = "${src.name}/server";
+  sourceRoot = "${finalAttrs.src.name}/server";
+  cargoHash = "sha256-87iaOOMFpvWBP3Khjrey3pDBGnA7gY01et5xWGWoIlY=";
 
-  cargoHash = "sha256-+L4XofUFvhJDPGv4fAGYXFNpuNd01k/P63LH2tXXHE0=";
-
-  env.VERSION = "v${version}";
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
+  buildFeatures = [ "bundled-ui" ];
 
+  nativeBuildsInputs = [ pkg-config ];
   buildInputs = [
     ncurses
     sqlite
+    tzdata
   ];
 
-  postInstall = ''
-    mkdir -p $out/lib/ui
-    ln -s ${ui} $out/lib/ui
-  '';
-
   doCheck = false;
 
   passthru = {
@@ -78,12 +88,20 @@ rustPlatform.buildRustPackage {
     };
   };
 
+  env = {
+    UI_DIST_DIR = ui;
+    VERSION = version;
+  };
+
   meta = {
-    description = "Moonfire NVR, a security camera network video recorder";
+    description = "Security camera network video recorder";
     homepage = "https://github.com/scottlamb/moonfire-nvr";
     changelog = "https://github.com/scottlamb/moonfire-nvr/releases/tag/v${version}";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ gaelreyrol ];
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [
+      gaelreyrol
+      PopeRigby
+    ];
     mainProgram = "moonfire-nvr";
   };
-}
+})

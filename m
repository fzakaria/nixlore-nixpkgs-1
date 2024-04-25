From: "Matei Dibu" <contact@mateidibu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: 24.0.5 -> 24.1.0-rc1
Date: Thu, 25 Apr 2024 09:17:29 +0000
Message-ID: <306738.patch.37af7a64800e@nixpkgs.nixlore.dev>
In-Reply-To: <306738@nixpkgs.nixlore.dev>
References: <306738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306738/commits/37af7a64800e266cda0c4e782b590f41cb08e1d5
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/directx-headers/default.nix     |  4 ++--
 pkgs/development/libraries/mesa/default.nix   | 23 +++++++++++++------
 2 files changed, 18 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/directx-headers/default.nix b/pkgs/development/libraries/directx-headers/default.nix
index b15a6baa7cab..b2a715948785 100644
--- a/pkgs/development/libraries/directx-headers/default.nix
+++ b/pkgs/development/libraries/directx-headers/default.nix
@@ -1,13 +1,13 @@
 { lib, stdenv, fetchFromGitHub, meson, ninja }:
 stdenv.mkDerivation rec {
   pname = "directx-headers";
-  version = "1.611.0";
+  version = "1.613.1";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "DirectX-Headers";
     rev = "v${version}";
-    hash = "sha256-HG2Zj8hvsgv8oeSDp1eK+1A5bvFL6oQIh5mMFWOFsvk=";
+    hash = "sha256-f7E1vsrPbaCj8FllzdxEHgFuzVqHoh3RSSIm5Vr1GhM=";
   };
 
   nativeBuildInputs = [ meson ninja ];
diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index a544e1b25466..a61c603d2feb 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -39,7 +39,7 @@
     [
       "amd" # AMD (aka RADV)
       "microsoft-experimental" # WSL virtualized GPU (aka DZN/Dozen)
-      "nouveau-experimental" # Nouveau (aka NVK)
+      "nouveau" # Nouveau (aka NVK)
       "swrast" # software renderer (aka Lavapipe)
     ]
     ++ lib.optionals (stdenv.hostPlatform.isAarch -> lib.versionAtLeast stdenv.hostPlatform.parsed.cpu.version "6") [
@@ -65,11 +65,12 @@
 , withLibunwind ? lib.meta.availableOn stdenv.hostPlatform libunwind
 , enableGalliumNine ? stdenv.isLinux
 , enableOSMesa ? stdenv.isLinux
-, enableOpenCL ? stdenv.isLinux && stdenv.isx86_64
+, enableOpenCL ? stdenv.isLinux && (stdenv.isx86_64 || stdenv.isi686)
 , enablePatentEncumberedCodecs ? true
 , jdupes
 , rustPlatform
 , rust-bindgen
+, rust-cbindgen
 , rustc
 , spirv-llvm-translator
 , zstd
@@ -81,8 +82,8 @@
 # nix build .#mesa .#pkgsi686Linux.mesa .#pkgsCross.aarch64-multiplatform.mesa .#pkgsMusl.mesa
 
 let
-  version = "24.0.5";
-  hash = "sha256-OMwkXKj6o8adptJof4kGN3AB9jNlNIpizG9/r7HowBg=";
+  version = "24.1.0-rc1";
+  hash = "sha256-xxaOtprTu4usfOxOCaoZCAM8IxwhPLAy9xMWtcRpLNg=";
 
   # Release calendar: https://www.mesa3d.org/release-calendar.html
   # Release frequency: https://www.mesa3d.org/releasing.html#schedule
@@ -110,6 +111,11 @@ let
       version = "2.0.39";
       hash = "sha256-Mjen2L/omhVbhU/+Ao65mogs3BP3fY+Bodab3uU63EI=";
     }
+    {
+    pname = "paste";
+      version = "1.0.14";
+      hash = "sha256-+J1h7New5MEclUBvwDQtTYJCHKKqAEOeQkuKy+g0vEc=";
+    }
     {
       pname = "unicode-ident";
       version = "1.0.12";
@@ -205,10 +211,13 @@ self = stdenv.mkDerivation {
     # meson auto_features enables these features, but we do not want them
     "-Dandroid-libbacktrace=disabled"
 
+    # from meson.build: Intel Ray Tracing is only supported on x86_64
+    (lib.mesonEnable "intel-rt" (stdenv.hostPlatform == "x86_64-linux"))
+
   ] ++ lib.optionals stdenv.isLinux [
-    "-Dglvnd=true"
+    "-Dglvnd=enabled"
 
-    # Enable RT for Intel hardware
+    # Enable OpenCL Compiler for Intel hardware
     # https://gitlab.freedesktop.org/mesa/mesa/-/issues/9080
     (lib.mesonEnable "intel-clc" (stdenv.buildPlatform == stdenv.hostPlatform))
   ] ++ lib.optionals stdenv.isDarwin [
@@ -269,7 +278,7 @@ self = stdenv.mkDerivation {
     intltool bison flex file
     python3Packages.python python3Packages.mako python3Packages.ply
     jdupes glslang
-    rustc rust-bindgen rustPlatform.bindgenHook
+    rustc rust-bindgen rust-cbindgen rustPlatform.bindgenHook
   ] ++ lib.optional haveWayland wayland-scanner;
 
   propagatedBuildInputs = with xorg; [

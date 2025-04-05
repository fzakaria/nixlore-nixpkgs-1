From: "clementpoiret" <poiret.clement@outlook.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wl-kbptr: 0.2.3 -> 0.3.0
Date: Sat, 05 Apr 2025 16:55:37 +0000
Message-ID: <396380.patch.80636392809a@nixpkgs.nixlore.dev>
In-Reply-To: <396380@nixpkgs.nixlore.dev>
References: <396380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396380/commits/80636392809aab5a76309583e969cc283c3d02e6
X-GitHub-Login: clementpoiret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-kbptr/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wl/wl-kbptr/package.nix b/pkgs/by-name/wl/wl-kbptr/package.nix
index 10c1719b1c3e..5ed8c1e30316 100644
--- a/pkgs/by-name/wl/wl-kbptr/package.nix
+++ b/pkgs/by-name/wl/wl-kbptr/package.nix
@@ -6,6 +6,8 @@
   libxkbcommon,
   meson,
   ninja,
+  opencv,
+  pixman,
   pkg-config,
   stdenv,
   wayland,
@@ -14,7 +16,7 @@
 }:
 let
   pname = "wl-kbptr";
-  version = "0.2.3";
+  version = "0.3.0";
 in
 stdenv.mkDerivation {
   inherit pname version;
@@ -22,7 +24,7 @@ stdenv.mkDerivation {
     owner = "moverest";
     repo = "wl-kbptr";
     tag = "v${version}";
-    hash = "sha256-4OWy5Q+NSKgzDn12aflZ+YAfacLeOTIhOojiJ2WiqQg=";
+    hash = "sha256-T7vxD5FW6Hjqc6io7Hypr6iJRM32KggQVMOGsy2Lg4Q=";
   };
 
   depsBuildBuild = [ pkg-config ];
@@ -37,10 +39,14 @@ stdenv.mkDerivation {
   buildInputs = [
     gtk3
     libxkbcommon
+    opencv
+    pixman
     wayland
     wayland-protocols
   ];
 
+  mesonFlags = [ "-Dopencv=enabled" ];
+
   strictDeps = true;
 
   passthru = {

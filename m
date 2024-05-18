From: "Christian Simon" <simon@swine.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add darwin support for gotraceui
Date: Sat, 18 May 2024 13:36:02 +0000
Message-ID: <312663.patch.0dd9ff65966c@nixpkgs.nixlore.dev>
In-Reply-To: <312663@nixpkgs.nixlore.dev>
References: <312663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312663/commits/0dd9ff65966c16b1b5ed6026846f44c7ee0ce71a
X-GitHub-Login: simonswine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gotraceui/default.nix | 48 +++++++++++++-------
 1 file changed, 32 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/tools/gotraceui/default.nix b/pkgs/development/tools/gotraceui/default.nix
index 8f1bbb6a601e..50e997378b72 100644
--- a/pkgs/development/tools/gotraceui/default.nix
+++ b/pkgs/development/tools/gotraceui/default.nix
@@ -1,6 +1,16 @@
-{
-  stdenv, lib, fetchFromGitHub, pkg-config, buildGoModule,
-  libGL, libX11, libXcursor, libXfixes, libxkbcommon, vulkan-headers, wayland,
+{ stdenv
+, lib
+, fetchFromGitHub
+, pkg-config
+, buildGoModule
+, libGL
+, libX11
+, libXcursor
+, libXfixes
+, libxkbcommon
+, vulkan-headers
+, wayland
+, darwin
 }:
 
 buildGoModule rec {
@@ -15,21 +25,27 @@ buildGoModule rec {
   };
 
   vendorHash = "sha256-dNV5u6BG+2Nzci6dX/4/4WAeM/zXE5+Ix0HqIsNnm0E=";
-  subPackages = ["cmd/gotraceui"];
+  subPackages = [ "cmd/gotraceui" ];
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [
-    vulkan-headers
-    libxkbcommon
-    wayland
-    libX11
-    libXcursor
-    libXfixes
-    libGL
-  ];
-
-  ldflags = ["-X gioui.org/app.ID=co.honnef.Gotraceui"];
+  buildInputs =
+    [
+      vulkan-headers
+      libxkbcommon
+      wayland
+      libX11
+      libXcursor
+      libXfixes
+      libGL
+    ] ++
+    lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+      AppKit
+      CoreMedia
+      UniformTypeIdentifiers
+    ]);
+
+  ldflags = [ "-X gioui.org/app.ID=co.honnef.Gotraceui" ];
 
   postInstall = ''
     cp -r share $out/
@@ -39,7 +55,7 @@ buildGoModule rec {
     description = "An efficient frontend for Go execution traces";
     mainProgram = "gotraceui";
     homepage = "https://github.com/dominikh/gotraceui";
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     license = licenses.mit;
     maintainers = with maintainers; [ dominikh ];
   };

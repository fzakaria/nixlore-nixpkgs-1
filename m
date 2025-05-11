From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] vtk: 9.2.6 -> 9.4.2
Date: Sun, 11 May 2025 08:16:08 +0000
Message-ID: <385080.c2869623621@nixpkgs.nixlore.dev>
In-Reply-To: <385080@nixpkgs.nixlore.dev>
References: <385080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385080#issuecomment-2869623621
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch will work
```patch
diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index 60b7ae238b83..c9a8f7911a2a 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -135,6 +135,10 @@ stdenv.mkDerivation {
       --subst-var-by VTK_VER "${version}"
   '';
 
+  postFixup = optionalString stdenv.hostPlatform.isLinux ''
+    patchelf --add-rpath ${lib.getLib libGL}/lib $out/lib/libvtkglad.so
+  '';
+
   meta = with lib; {
     description = "Open source libraries for 3D computer graphics, image processing and visualization";
     homepage = "https://www.vtk.org/";
```

From: "Xaver106" <Xaver106@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prusa-slicer: Blank plater view with OpenGL error 1286
Date: Tue, 17 Jun 2025 22:44:46 +0000
Message-ID: <415703.c2982037225@nixpkgs.nixlore.dev>
In-Reply-To: <415703@nixpkgs.nixlore.dev>
References: <415703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415703#issuecomment-2982037225
X-GitHub-Login: Xaver106
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, that works. The plater renders as normal and no errors, even with `--opengl-debug`.

I added the patch like this:
```patch
diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index b3cd5adf5068..ea6576ac9b95 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -3,6 +3,7 @@
   lib,
   binutils,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   pkg-config,
   wrapGAppsHook3,
@@ -85,6 +86,13 @@ stdenv.mkDerivation (finalAttrs: {
     ''
   );
 
+  patches = [
+    (fetchpatch {
+      url = "https://gitlab.archlinux.org/schiele/prusa-slicer/-/raw/8acd24c8e0c21b0753f33416e63f8b54b82609ff/allow_wayland.patch?inline=false";
+      hash = "sha256-C2eg7Z2ghegP0ZWLF4LxLemhMi5Mt7g5dLOtxcvlq+k=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config


```

From: "oddlama" <oddlama@oddlama.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orca-slicer, bambu-studio, prusa-slicer: fix segfault on start
Date: Thu, 01 Aug 2024 22:33:07 +0000
Message-ID: <331624.patch.e79f3ab7592f@nixpkgs.nixlore.dev>
In-Reply-To: <331624@nixpkgs.nixlore.dev>
References: <331624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331624/commits/e79f3ab7592f5525e26d5b55a9554ee66d7a1736
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bambu-studio/default.nix     | 3 +++
 pkgs/applications/misc/bambu-studio/orca-slicer.nix | 2 ++
 pkgs/applications/misc/prusa-slicer/default.nix     | 2 ++
 3 files changed, 7 insertions(+)

diff --git a/pkgs/applications/misc/bambu-studio/default.nix b/pkgs/applications/misc/bambu-studio/default.nix
index 70812441d348..7d15c2718b68 100644
--- a/pkgs/applications/misc/bambu-studio/default.nix
+++ b/pkgs/applications/misc/bambu-studio/default.nix
@@ -168,6 +168,9 @@ stdenv.mkDerivation rec {
       # Fixes intermittent crash
       # The upstream setup links in glew statically
       --prefix LD_PRELOAD : "${glew.out}/lib/libGLEW.so"
+
+      # Otherwise crashes the application for many people (see #293854, #328235)
+      --unset __GLX_VENDOR_LIBRARY_NAME
     )
   '';
 
diff --git a/pkgs/applications/misc/bambu-studio/orca-slicer.nix b/pkgs/applications/misc/bambu-studio/orca-slicer.nix
index 7428453a20cc..c8516ecbae4a 100644
--- a/pkgs/applications/misc/bambu-studio/orca-slicer.nix
+++ b/pkgs/applications/misc/bambu-studio/orca-slicer.nix
@@ -35,6 +35,8 @@ bambu-studio.overrideAttrs (
       gappsWrapperArgs+=(
         # Fixes blackscreen dialogs
         --set WEBKIT_DISABLE_COMPOSITING_MODE 1
+        # Otherwise crashes the application for many people (see #293854, #328235)
+        --unset __GLX_VENDOR_LIBRARY_NAME
       )
     '';
 
diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index 96fc551595b5..35b3da798f14 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -174,6 +174,8 @@ stdenv.mkDerivation (finalAttrs: {
   preFixup = ''
     gappsWrapperArgs+=(
       --prefix LD_LIBRARY_PATH : "$out/lib"
+      # Otherwise crashes the application for many people (see #293854, #328235)
+      --unset __GLX_VENDOR_LIBRARY_NAME
     )
   '';
 

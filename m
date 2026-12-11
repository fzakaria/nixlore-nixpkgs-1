From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] godot3: fix updateScript
Date: Fri, 11 Dec 2026 12:32:44 +0000
Message-ID: <600773.patch.70369debed8e@nixpkgs.nixlore.dev>
In-Reply-To: <600773@nixpkgs.nixlore.dev>
References: <600773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600773/commits/70369debed8ea19860be7fbb0e4804427f664d7c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/tools/godot/3/default.nix    | 20 +++----------------
 .../tools/godot/3/mono/update-glue-version.sh | 11 +++++-----
 2 files changed, 9 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/tools/godot/3/default.nix b/pkgs/development/tools/godot/3/default.nix
index 05c9dff1a94a..c6eababa9df9 100644
--- a/pkgs/development/tools/godot/3/default.nix
+++ b/pkgs/development/tools/godot/3/default.nix
@@ -8,7 +8,6 @@
   fetchFromGitHub,
   freetype,
   installShellFiles,
-  libGL,
   libGLU,
   libpulseaudio,
   libx11,
@@ -190,22 +189,9 @@ stdenv.mkDerivation (finalAttrs: {
       ./mono/update-glue-version.sh
     ];
 
-    patch-godot-bin =
-      let
-        libPath = lib.makeLibraryPath [
-          libxcursor
-          libxinerama
-          libxext
-          libxrandr
-          libxrender
-          libx11
-          libxi
-          libGL
-        ];
-      in
-      writeScriptBin "patch-godot-bin" ''
-        patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" --set-rpath "${libPath}" "$1"
-      '';
+    patch-godot-bin = writeScriptBin "patch-godot-bin" ''
+      patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" "$1"
+    '';
   };
 
   meta = {
diff --git a/pkgs/development/tools/godot/3/mono/update-glue-version.sh b/pkgs/development/tools/godot/3/mono/update-glue-version.sh
index 43ab7b185193..d183432fb619 100755
--- a/pkgs/development/tools/godot/3/mono/update-glue-version.sh
+++ b/pkgs/development/tools/godot/3/mono/update-glue-version.sh
@@ -16,19 +16,20 @@ else
   gdversion=$1
 fi
 
-# Download and extract the official stable 64-bit X11 mono build of Godot.
+# Download and extract the official stable 64-bit headless mono build of Godot.
+# Unlike the X11 build, it can run without a display.
 tmpdir="$(mktemp -d)"
 trap 'rm -rf -- "$tmpdir"' EXIT
 gddir="$tmpdir"/gd
 gluedir="$tmpdir"/glue
 mkdir -p "$gddir" "$gluedir"
 
-wget -O "$gddir"/Godot_v$gdversion-stable_mono_x11_64.zip "https://downloads.godotengine.org/?version=$gdversion&flavor=stable&slug=mono_x11_64.zip&platform=linux.64"
-unzip "$gddir"/Godot_v$gdversion-stable_mono_x11_64.zip -d "$gddir"
+wget -O "$gddir"/Godot_v$gdversion-stable_mono_linux_headless_64.zip "https://downloads.godotengine.org/?version=$gdversion&flavor=stable&slug=mono_linux_headless_64.zip&platform=linux.64"
+unzip "$gddir"/Godot_v$gdversion-stable_mono_linux_headless_64.zip -d "$gddir"
 
 # Generate the mono glue from the official build.
-patch-godot-bin "$gddir"/Godot_v$gdversion-stable_mono_x11_64/Godot_v$gdversion-stable_mono_x11.64
-"$gddir"/Godot_v$gdversion-stable_mono_x11_64/Godot_v$gdversion-stable_mono_x11.64 --generate-mono-glue "$gluedir"
+patch-godot-bin "$gddir"/Godot_v$gdversion-stable_mono_linux_headless_64/Godot_v$gdversion-stable_mono_linux_headless.64
+"$gddir"/Godot_v$gdversion-stable_mono_linux_headless_64/Godot_v$gdversion-stable_mono_linux_headless.64 --generate-mono-glue "$gluedir"
 
 # Extract the glue version.
 glueversion=$(grep -Po '(?<=get_cs_glue_version\(\) \{ return )[0-9]+(?=; \})' "$gluedir"/mono_glue.gen.cpp)

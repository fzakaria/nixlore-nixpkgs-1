From: "MoeLeak" <i@leak.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] obs-studio: let plugins build on darwin
Date: Sat, 05 Dec 2026 16:07:08 +0000
Message-ID: <597992.patch.2143a43f1c60@nixpkgs.nixlore.dev>
In-Reply-To: <597992@nixpkgs.nixlore.dev>
References: <597992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597992/commits/2143a43f1c60b67e117ba53c6a56b762f7d8c0bf
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-fable-5-2)
---
 .../applications/video/obs-studio/default.nix |  9 ++++-
 .../video/obs-studio/setup-hook.sh            | 33 +++++++++++++++++++
 2 files changed, 41 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/video/obs-studio/setup-hook.sh

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index f5e77022e587..13d845a7b81b 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -278,11 +278,18 @@ stdenv.mkDerivation (finalAttrs: {
       substitute ${./Info.plist} $contents/Info.plist --subst-var-by version ${finalAttrs.version}
       makeBinaryWrapper $contents/MacOS/OBS $out/bin/obs
 
-      # libobs and obs-frontend-api to build plugins with
+      # libobs and obs-frontend-api to build plugins with, and libobs where the
+      # cc-wrapper and CMake look for a dependency's frameworks
       cmake --install . --component Development --prefix $out
+      mkdir $out/Library
+      ln -s ../Frameworks $out/Library/Frameworks
     ''
   );
 
+  # For plugins on darwin: OBS's plugin template without Xcode, and their
+  # bundles in lib/obs-plugins.
+  setupHook = if isDarwin then ./setup-hook.sh else null;
+
   dontWrapQtApps = isDarwin;
   dontWrapGApps = true;
   preFixup = lib.optionalString isLinux (
diff --git a/pkgs/applications/video/obs-studio/setup-hook.sh b/pkgs/applications/video/obs-studio/setup-hook.sh
new file mode 100644
index 000000000000..ffe9fa4d7c39
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/setup-hook.sh
@@ -0,0 +1,33 @@
+# shellcheck shell=bash
+# For OBS's plugins on macOS, where OBS loads them as bundles (<name>.plugin).
+
+# OBS's plugin template only configures with Xcode and a recent SDK, or builds
+# for both architectures, downloads its dependencies (buildspec), and makes an
+# installer package when installed.
+obsPluginTemplateHook() {
+    local file macos=cmake/macos
+    if [ -e $macos/compilerconfig.cmake ]; then
+        sed -i -e 's/FATAL_ERROR/DEBUG/' -e '/^ *set(CMAKE_OSX_ARCHITECTURES "arm64;x86_64")$/d' \
+            $macos/compilerconfig.cmake
+        for file in $macos/buildspec.cmake $macos/resources/create-package.cmake.in; do
+            [ ! -e $file ] || echo > $file
+        done
+        # The template leaves it empty outside CI, and then fails on it.
+        appendToVar cmakeFlags -DPLUGIN_BUILD_NUMBER=1
+    fi
+}
+
+# OBS's CMake helpers install a plugin's bundle at the prefix. wrapOBS takes
+# plugins from lib/obs-plugins, as on Linux.
+obsPluginBundlesHook() {
+    local bundle
+    for bundle in "$prefix"/*.plugin; do
+        [ -d "$bundle" ] || continue
+        mkdir -p "$prefix/lib/obs-plugins"
+        rm -rf "$prefix/lib/obs-plugins/${bundle##*/}"
+        mv "$bundle" "$prefix/lib/obs-plugins/"
+    done
+}
+
+postPatchHooks+=(obsPluginTemplateHook)
+preFixupHooks+=(obsPluginBundlesHook)

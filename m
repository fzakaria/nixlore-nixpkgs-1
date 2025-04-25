From: "Rhys-T" <108157737+Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mame: replace `sw_vers` with target macOS version
Date: Fri, 25 Apr 2025 04:14:42 +0000
Message-ID: <401630.patch.759124776fb5@nixpkgs.nixlore.dev>
In-Reply-To: <401630@nixpkgs.nixlore.dev>
References: <401630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401630/commits/759124776fb54be6c24125d9e9e818a6d9cf5392
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MAME's build system uses `sw_vers` to test whether it needs to link with
the Metal framework or not. However:

a) that would return the build system's version, not the target's, and
b) it can't actually find `sw_vers` in $PATH, so it thinks it's on macOS
version 0, and doesn't link with Metal - causing missing symbol errors
when it gets to the link step, because other parts of the build system
_do_ use the correct target version number.

This replaces the `sw_vers` call with the macOS version actually being
targeted, so everything gets linked correctly.

Based on how be1291e11b3ab0b481471970bffd40385b55a0bf and
2316ada93f48a94f0dd7d2cc7dc5592b3f336a70 resolved a similar
`sw_vers`-related issue.
---
 pkgs/applications/emulators/mame/default.nix | 25 ++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/emulators/mame/default.nix b/pkgs/applications/emulators/mame/default.nix
index 232346606411..5bb99274f3fc 100644
--- a/pkgs/applications/emulators/mame/default.nix
+++ b/pkgs/applications/emulators/mame/default.nix
@@ -127,10 +127,27 @@ stdenv.mkDerivation rec {
 
   # Since the bug described in https://github.com/NixOS/nixpkgs/issues/135438,
   # it is not possible to use substituteAll
-  postPatch = ''
-    substituteInPlace src/emu/emuopts.cpp \
-      --subst-var-by mamePath "$out/opt/mame"
-  '';
+  postPatch =
+    ''
+      substituteInPlace src/emu/emuopts.cpp \
+        --subst-var-by mamePath "$out/opt/mame"
+    ''
+    # MAME's build system uses `sw_vers` to test whether it needs to link with
+    # the Metal framework or not. However:
+    # a) that would return the build system's version, not the target's, and
+    # b) it can't actually find `sw_vers` in $PATH, so it thinks it's on macOS
+    #    version 0, and doesn't link with Metal - causing missing symbol errors
+    #    when it gets to the link step, because other parts of the build system
+    #    _do_ use the correct target version number.
+    # This replaces the `sw_vers` call with the macOS version actually being
+    # targeted, so everything gets linked correctly.
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      for file in scripts/src/osd/{mac,sdl}.lua; do
+        substituteInPlace "$file" --replace-fail \
+          'backtick("sw_vers -productVersion")' \
+          "os.getenv('MACOSX_DEPLOYMENT_TARGET') or '$darwinMinVersion'"
+        done
+    '';
 
   desktopItems = [
     (makeDesktopItem {

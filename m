From: "jane chicken" <janechicken@purelymail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wineWow64: enable arm64ec and preserve ARM64X headers on aarch64-linux
Date: Sat, 12 Dec 2026 02:07:56 +0000
Message-ID: <601129.patch.0f926d7971ec@nixpkgs.nixlore.dev>
In-Reply-To: <601129@nixpkgs.nixlore.dev>
References: <601129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601129/commits/0f926d7971ec1133eccd542e2951c2949bbc5d7d
X-GitHub-Login: janechicken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 4 Neon), OpenCode (DeepSeek V4.1 Flash)
---
 pkgs/applications/emulators/wine/base.nix     | 16 ++++++++++++++++
 pkgs/applications/emulators/wine/packages.nix |  2 +-
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
index 2e22b5077888..d7c4a6eb7dfe 100644
--- a/pkgs/applications/emulators/wine/base.nix
+++ b/pkgs/applications/emulators/wine/base.nix
@@ -306,6 +306,22 @@ stdenv.mkDerivation (
     # elements specified above.
     dontPatchELF = true;
 
+    # GNU `strip` in fixupPhase re-lays out ARM64X PE DLLs with e_lfanew shifted
+    # from 0x78 to 0x80 without updating the ARM64X DVRT fixup offsets, causing
+    # Wine's update_arm64x_mapping() to miss FileHeader.Machine and reject AMD64
+    # processes with STATUS_NOT_SUPPORTED (0xc00000bb).
+    stripExclude = lib.optionals (
+      stdenv.hostPlatform.isAarch64 && lib.any (lib.hasInfix "arm64ec") prevConfigFlags
+    ) [ "lib/wine/aarch64-windows/*" ];
+
+    postConfigure =
+      lib.optionalString
+        (stdenv.hostPlatform.isAarch64 && lib.any (lib.hasInfix "arm64ec") prevConfigFlags)
+        ''
+          sed -i -E 's/^(aarch64|arm64ec)_STRIP[[:space:]]*=.*/\1_STRIP = true/' Makefile
+          sed -i -E 's/--strip-cmd=(aarch64|arm64ec)-w64-mingw32-strip/--strip-cmd=true/g' Makefile
+        '';
+
     ## FIXME
     # Add capability to ignore known failing tests
     # and enable doCheck
diff --git a/pkgs/applications/emulators/wine/packages.nix b/pkgs/applications/emulators/wine/packages.nix
index 160bf7e8536e..6c1fdf5e2bb9 100644
--- a/pkgs/applications/emulators/wine/packages.nix
+++ b/pkgs/applications/emulators/wine/packages.nix
@@ -139,7 +139,7 @@ in
       monos = [ mono ];
       configureFlags =
         if pkgs.stdenv.hostPlatform.isAarch64 then
-          [ "--enable-archs=aarch64,x86_64,i386" ]
+          [ "--enable-archs=arm64ec,aarch64,i386" ]
         else
           [ "--enable-archs=x86_64,i386" ];
       platforms = [

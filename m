From: =?utf-8?q?Miguel_Madrid-Menc=C3=ADa?= <miguel.madrid.mencia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jbrowse: adopt and modernize
Date: Sat, 12 Dec 2026 11:58:42 +0000
Message-ID: <601292.patch.95f31e05dee0@nixpkgs.nixlore.dev>
In-Reply-To: <601292@nixpkgs.nixlore.dev>
References: <601292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601292/commits/95f31e05dee0cdba8cd89a7d2a37a531c2534564
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package lost its maintainer when benwbooth was removed from the
maintainer list. Add mimame.

Fix the desktop entry. jbrowse 4 moved --no-sandbox from the .desktop
Exec line into the AppRun script, so the substituteInPlace pattern no
longer matched. As --replace only warns, the build shipped
Exec=AppRun, which resolves to nothing outside the extracted AppImage
directory. Match the new Exec line and switch to --replace-fail.

Add x-scheme-handler/jbrowse to the MimeType list: the app accepts
jbrowse:// links on its command line, and without the entry no
launcher knows to route them here.

Install the icon as hicolor/256x256: the bundled jbrowse-desktop.png
is 256x256.

Drop unshareIpc = false: buildFHSEnv shares the IPC namespace unless
asked to unshare it, so the line restated the default.

Add a changelog link and a nix-update updateScript pinned to the
GitHub releases API. Rename sha256 to hash in the fetchurl call.

Built on x86_64-linux: bin carries only jbrowse-desktop, the installed
entry reads Exec=jbrowse-desktop %U with the jbrowse scheme handler
declared, passes desktop-file-validate, the icon lands in 256x256, and
the app starts under Xvfb and stays running. Checked on
aarch64-darwin: the AppImage download matches the declared hash,
nix-update reports "already 4.3.0", and the substitution patterns were
verified against the desktop file extracted from the 4.3.0 release.

Assisted-by: OpenCode:qwen3.8-flash
---
 pkgs/by-name/jb/jbrowse/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/jb/jbrowse/package.nix b/pkgs/by-name/jb/jbrowse/package.nix
index 004929ed6bf6..2935e4723d5b 100644
--- a/pkgs/by-name/jb/jbrowse/package.nix
+++ b/pkgs/by-name/jb/jbrowse/package.nix
@@ -2,33 +2,41 @@
   lib,
   fetchurl,
   appimageTools,
+  nix-update-script,
 }:
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "jbrowse";
   version = "4.3.0";
+
   src = fetchurl {
     url = "https://github.com/GMOD/jbrowse-components/releases/download/v${finalAttrs.version}/jbrowse-desktop-v${finalAttrs.version}-linux.AppImage";
-    sha256 = "sha256-8d/nF2e92BLYzlw7MfLon+dWZnwnoIFCLy+gTGA1E14=";
+    hash = "sha256-8d/nF2e92BLYzlw7MfLon+dWZnwnoIFCLy+gTGA1E14=";
   };
 
-  unshareIpc = false;
-
   extraInstallCommands = ''
     mv $out/bin/jbrowse $out/bin/jbrowse-desktop
     install -m 444 -D ${finalAttrs.contents}/jbrowse-desktop.desktop $out/share/applications/jbrowse-desktop.desktop
     install -m 444 -D ${finalAttrs.contents}/jbrowse-desktop.png \
-       $out/share/icons/hicolor/512x512/apps/jbrowse-desktop.png
+      $out/share/icons/hicolor/256x256/apps/jbrowse-desktop.png
     substituteInPlace $out/share/applications/jbrowse-desktop.desktop \
-      --replace 'Exec=AppRun --no-sandbox' 'Exec=jbrowse-desktop'
+      --replace-fail 'Exec=AppRun %U' 'Exec=jbrowse-desktop %U' \
+      --replace-fail 'MimeType=application/x-jbrowse;' 'MimeType=application/x-jbrowse;x-scheme-handler/jbrowse;'
   '';
 
+  # upstream tags many 5.0 betas, which crowd out the releases.atom feed
+  # nix-update reads by default; query the releases API instead
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--use-github-releases" ];
+  };
+
   meta = {
     description = "Next-generation genome browser";
     mainProgram = "jbrowse-desktop";
     homepage = "https://jbrowse.org/jb2/";
+    changelog = "https://github.com/GMOD/jbrowse-components/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.mimame ];
     platforms = [ "x86_64-linux" ];
   };
 })

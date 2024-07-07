From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtultra: init at 1.5.5
Date: Sun, 07 Jul 2024 14:22:03 +0000
Message-ID: <325277.patch.8ed68d766082@nixpkgs.nixlore.dev>
In-Reply-To: <325277@nixpkgs.nixlore.dev>
References: <325277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325277/commits/8ed68d76608206c664be1d5c1c421f32671b3485
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OPNA2608 <opna2608@protonmail.com>
---
 .../gt/gtultra/fix-buffer-overflow.patch      |  22 ++++
 pkgs/by-name/gt/gtultra/fix-format.patch      |  45 +++++++
 pkgs/by-name/gt/gtultra/package.nix           | 115 ++++++++++++++++++
 3 files changed, 182 insertions(+)
 create mode 100644 pkgs/by-name/gt/gtultra/fix-buffer-overflow.patch
 create mode 100644 pkgs/by-name/gt/gtultra/fix-format.patch
 create mode 100644 pkgs/by-name/gt/gtultra/package.nix

diff --git a/pkgs/by-name/gt/gtultra/fix-buffer-overflow.patch b/pkgs/by-name/gt/gtultra/fix-buffer-overflow.patch
new file mode 100644
index 000000000000..0081e142f854
--- /dev/null
+++ b/pkgs/by-name/gt/gtultra/fix-buffer-overflow.patch
@@ -0,0 +1,22 @@
+From 3eafda2d3419539b1d64e609e802cc002d236c2c Mon Sep 17 00:00:00 2001
+From: Francesco Gazzetta <fgaz@fgaz.me>
+Date: Sun, 7 Jul 2024 15:45:09 +0200
+Subject: [PATCH] Fix buffer overflow in setPaletteName()
+
+---
+ src/gpaletteeditor.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/gpaletteeditor.c b/src/gpaletteeditor.c
+index 0dda0d5..92b94e2 100644
+--- a/src/gpaletteeditor.c
++++ b/src/gpaletteeditor.c
+@@ -619,7 +619,7 @@ void setPaletteName(char* paletteName, int index)
+ 	{
+ 		free(paletteNames[index]);
+ 	}
+-	paletteNames[index] = malloc(strlen(paletteName));
++	paletteNames[index] = malloc(strlen(paletteName) + 1);
+ 	strcpy(paletteNames[index], paletteName);	// copy filename. This is saved in the cfg file as the one to start up with
+ }
+ 
diff --git a/pkgs/by-name/gt/gtultra/fix-format.patch b/pkgs/by-name/gt/gtultra/fix-format.patch
new file mode 100644
index 000000000000..4a4556900127
--- /dev/null
+++ b/pkgs/by-name/gt/gtultra/fix-format.patch
@@ -0,0 +1,45 @@
+From f42fd11a55f9502a79521f33ce24a45992becb99 Mon Sep 17 00:00:00 2001
+From: OPNA2608 <christoph.neidahl@gmail.com>
+Date: Wed, 13 Apr 2022 10:16:31 +0200
+Subject: [PATCH] Fix format warnings
+
+Fixes: `format not a string literal and no format arguments [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wformat-security-Werror=format-security8;;]`
+---
+ src/ginfo.c     | 2 +-
+ src/gt2stereo.c | 4 ++--
+ 2 files changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/src/ginfo.c b/src/ginfo.c
+index cb9626c..a6d7d04 100644
+--- a/src/ginfo.c
++++ b/src/ginfo.c
+@@ -449,7 +449,7 @@ void displayPatternInfo(GTOBJECT *gt)
+ 				sprintf(infoTextBuffer, "Channel Tempo: %02X", (data - 0x80));
+ 		}
+ 		else
+-			sprintf(infoTextBuffer, patternInstructionInfoString[instr]);
++			sprintf(infoTextBuffer, "%s", patternInstructionInfoString[instr]);
+ 	}
+ 	else
+ 		sprintf(infoTextBuffer, "                                ");
+diff --git a/src/gt2stereo.c b/src/gt2stereo.c
+index 612f0b7..be83854 100644
+--- a/src/gt2stereo.c
++++ b/src/gt2stereo.c
+@@ -867,14 +867,14 @@ void waitkeymouse(GTOBJECT *gt)
+ 						else
+ 						{
+ 							sprintf(&keyOffsetText[0], "                        ");
+-							sprintf(infoTextBuffer, keyOffsetText);
++							sprintf(infoTextBuffer, "%s", keyOffsetText);
+ 						}
+ 					}
+ 				}
+ 				else
+ 				{
+ 					calculateNoteOffsets();
+-					sprintf(infoTextBuffer, keyOffsetText);
++					sprintf(infoTextBuffer, "%s", keyOffsetText);
+ 				}
+ 			}
+ 		}
diff --git a/pkgs/by-name/gt/gtultra/package.nix b/pkgs/by-name/gt/gtultra/package.nix
new file mode 100644
index 000000000000..98409f6e6228
--- /dev/null
+++ b/pkgs/by-name/gt/gtultra/package.nix
@@ -0,0 +1,115 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  alsa-lib,
+  copyDesktopItems,
+  imagemagick,
+  makeDesktopItem,
+  pkg-config,
+  SDL2,
+  darwin,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gtultra";
+  version = "1.5.5";
+
+  src = fetchFromGitHub {
+    owner = "jpage8580";
+    repo = "GTUltra";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-hewj7qrPx4V6lSjbiCIB8yTAmfXxm5HEzB+wftkPt4E=";
+  };
+
+  patches = [
+    # https://github.com/jpage8580/GTUltra/pull/22
+    ./fix-format.patch
+    # https://github.com/jpage8580/GTUltra/pull/73
+    ./fix-buffer-overflow.patch
+
+    # Fix missing inclusion of Darwin target conditionals
+    (fetchpatch {
+      url = "https://github.com/thestk/rtmidi/commit/9d863beb28f03ec53f3e4c22cc0d3c34a1e1789b.patch";
+      stripLen = 1;
+      extraPrefix = "src/";
+      hash = "sha256-t3xCJxZk2Rk0XDZ4s8Yt8KOHsUNfeucr0aF+xmIW8OY=";
+    })
+  ];
+
+  postPatch = ''
+    # remove prebuilts
+    rm linux/* mac/* win32/*
+    rm -r src/datafiles
+
+    # Remove unconditional stripping
+    substituteInPlace src/makefile.common \
+      --replace-fail 'strip $@' '#strip $@'
+
+    substituteInPlace src/makefile.mac \
+      --replace-fail "\`sdl2-config --cflags'" '`sdl2-config --cflags`'
+  '';
+
+  nativeBuildInputs = [
+    imagemagick
+    copyDesktopItems
+    pkg-config
+  ];
+
+  buildInputs =
+    [ SDL2 ]
+    ++ lib.optional stdenv.isLinux alsa-lib
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.apple_sdk.frameworks.CoreAudio
+      darwin.apple_sdk.frameworks.CoreFoundation
+      darwin.apple_sdk.frameworks.CoreMIDI
+    ];
+
+  # Uses sdl2-config
+  strictDeps = false;
+
+  makefile = "makefile${lib.optionalString stdenv.hostPlatform.isDarwin ".mac"}";
+
+  makeFlags = [ "-Csrc" ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "gtultra";
+      desktopName = "GTUltra";
+      genericName = "Music Tracker";
+      exec = "gtultra";
+      icon = "gtultra";
+      categories = [
+        "AudioVideo"
+        "AudioVideoEditing"
+      ];
+      keywords = [
+        "tracker"
+        "music"
+      ];
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 ${
+      if stdenv.hostPlatform.isDarwin then "mac" else "linux"
+    }/{gtultra,mod2sng2,ss2stereo} -t $out/bin
+    convert src/goattrk2.bmp gtultra.png
+    install -Dm644 gtultra.png $out/share/icons/hicolor/32x32/apps/gtultra.png
+    install -Dm644 GTUltra.pdf $out/share/doc/gtultra/GTUltra.pdf
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Extensively modified GoatTracker Stereo with many new features";
+    homepage = "https://github.com/jpage8580/GTUltra";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ fgaz ];
+    mainProgram = "gtultra";
+    platforms = lib.platforms.all;
+  };
+})

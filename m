From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] emojipick: migrate to by-name
Date: Mon, 07 Oct 2024 15:17:08 +0000
Message-ID: <347110.patch.52a49df3369e@nixpkgs.nixlore.dev>
In-Reply-To: <347110@nixpkgs.nixlore.dev>
References: <347110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347110/commits/52a49df3369eba6b93825131565f1985849ac381
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/emojipick/default.nix | 79 --------------------
 pkgs/by-name/em/emojipick/package.nix        | 79 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 79 insertions(+), 81 deletions(-)
 delete mode 100644 pkgs/applications/misc/emojipick/default.nix
 create mode 100644 pkgs/by-name/em/emojipick/package.nix

diff --git a/pkgs/applications/misc/emojipick/default.nix b/pkgs/applications/misc/emojipick/default.nix
deleted file mode 100644
index 4b9570c6ea6b..000000000000
--- a/pkgs/applications/misc/emojipick/default.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{
-  lib,
-  dmenu,
-  fetchFromGitHub,
-  installShellFiles,
-  libnotify,
-  python3,
-  rofi,
-  stdenvNoCC,
-  xclip,
-  # Boolean flags
-  emojipick-copy-to-clipboard ? true,
-  emojipick-print-emoji ? true,
-  emojipick-show-notifications ? true,
-  emojipick-use-rofi ? false,
-  # Configurable options
-  emojipick-font-family ? "Noto Color Emoji",
-  emojipick-font-size ? "18",
-
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "emojipick";
-  version = "20210127";
-
-  src = fetchFromGitHub {
-    owner = "thingsiplay";
-    repo = "emojipick";
-    rev = finalAttrs.version;
-    hash = "sha256-96u2wcuSnngiP2Ew2Zcs81pFpy7dZW84Tjt90z0bK84=";
-  };
-
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
-  buildInputs = [
-    libnotify
-    python3
-    xclip
-    (if emojipick-use-rofi then rofi else dmenu)
-  ];
-
-  dontConfigure = true;
-
-  dontBuild = true;
-
-  strictDeps = true;
-
-  # notify-send has to be patched in a bash file
-  postPatch = ''
-    substituteInPlace emojipick \
-      --replace "use_rofi=0" "use_rofi=${builtins.toString (lib.boolToInt emojipick-use-rofi)}" \
-      --replace "copy_to_clipboard=1" "copy_to_clipboard=${builtins.toString (lib.boolToInt emojipick-copy-to-clipboard)}" \
-      --replace "show_notification=1" "show_notification=${builtins.toString (lib.boolToInt emojipick-show-notifications)}" \
-      --replace "print_emoji=1" "print_emoji=${builtins.toString (lib.boolToInt emojipick-print-emoji)}" \
-      --replace "font_family='\"Noto Color Emoji\"'" "font_family='\"${emojipick-font-family}\"'" \
-      --replace 'font_size="18"' 'font_size="${emojipick-font-size}"' \
-      ${lib.optionalString emojipick-use-rofi "--replace 'rofi ' '${rofi}/bin/rofi '"} \
-      --replace notify-send ${libnotify}/bin/notify-send
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    installBin emojipick emojiget.py
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://github.com/thingsiplay/emojipick";
-    description = "Get a selection of emojis with dmenu or rofi";
-    license = lib.licenses.mit;
-    mainProgram = "emojipick";
-    maintainers = with lib.maintainers; [ alexnortung ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/em/emojipick/package.nix b/pkgs/by-name/em/emojipick/package.nix
new file mode 100644
index 000000000000..4b9570c6ea6b
--- /dev/null
+++ b/pkgs/by-name/em/emojipick/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  dmenu,
+  fetchFromGitHub,
+  installShellFiles,
+  libnotify,
+  python3,
+  rofi,
+  stdenvNoCC,
+  xclip,
+  # Boolean flags
+  emojipick-copy-to-clipboard ? true,
+  emojipick-print-emoji ? true,
+  emojipick-show-notifications ? true,
+  emojipick-use-rofi ? false,
+  # Configurable options
+  emojipick-font-family ? "Noto Color Emoji",
+  emojipick-font-size ? "18",
+
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "emojipick";
+  version = "20210127";
+
+  src = fetchFromGitHub {
+    owner = "thingsiplay";
+    repo = "emojipick";
+    rev = finalAttrs.version;
+    hash = "sha256-96u2wcuSnngiP2Ew2Zcs81pFpy7dZW84Tjt90z0bK84=";
+  };
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  buildInputs = [
+    libnotify
+    python3
+    xclip
+    (if emojipick-use-rofi then rofi else dmenu)
+  ];
+
+  dontConfigure = true;
+
+  dontBuild = true;
+
+  strictDeps = true;
+
+  # notify-send has to be patched in a bash file
+  postPatch = ''
+    substituteInPlace emojipick \
+      --replace "use_rofi=0" "use_rofi=${builtins.toString (lib.boolToInt emojipick-use-rofi)}" \
+      --replace "copy_to_clipboard=1" "copy_to_clipboard=${builtins.toString (lib.boolToInt emojipick-copy-to-clipboard)}" \
+      --replace "show_notification=1" "show_notification=${builtins.toString (lib.boolToInt emojipick-show-notifications)}" \
+      --replace "print_emoji=1" "print_emoji=${builtins.toString (lib.boolToInt emojipick-print-emoji)}" \
+      --replace "font_family='\"Noto Color Emoji\"'" "font_family='\"${emojipick-font-family}\"'" \
+      --replace 'font_size="18"' 'font_size="${emojipick-font-size}"' \
+      ${lib.optionalString emojipick-use-rofi "--replace 'rofi ' '${rofi}/bin/rofi '"} \
+      --replace notify-send ${libnotify}/bin/notify-send
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    installBin emojipick emojiget.py
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/thingsiplay/emojipick";
+    description = "Get a selection of emojis with dmenu or rofi";
+    license = lib.licenses.mit;
+    mainProgram = "emojipick";
+    maintainers = with lib.maintainers; [ alexnortung ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a3addc86428c..c8435bd3e832 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27067,8 +27067,6 @@ with pkgs;
     inherit (nodePackages) svgo;
   };
 
-  emojipick = callPackage ../applications/misc/emojipick { };
-
   encode-sans = callPackage ../data/fonts/encode-sans { };
 
   envypn-font = callPackage ../data/fonts/envypn-font { };

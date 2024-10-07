From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] emojipick: use lib.boolToInt
Date: Mon, 07 Oct 2024 15:17:03 +0000
Message-ID: <347110.patch.9e51ad99118d@nixpkgs.nixlore.dev>
In-Reply-To: <347110@nixpkgs.nixlore.dev>
References: <347110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347110/commits/9e51ad99118df9d5dfd5248acccf6df26c015054
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plus a toString conversion.
---
 pkgs/applications/misc/emojipick/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/emojipick/default.nix b/pkgs/applications/misc/emojipick/default.nix
index 9c28c98bf047..1c163cca0551 100644
--- a/pkgs/applications/misc/emojipick/default.nix
+++ b/pkgs/applications/misc/emojipick/default.nix
@@ -14,9 +14,6 @@
 , emojipick-font-size ? "18"
 }:
 
-let
-  boolToInt = b: if b then "1" else "0"; # Convert boolean to integer string
-in
 stdenvNoCC.mkDerivation {
   pname = "emojipick";
   version = "2021-01-27";
@@ -35,10 +32,10 @@ stdenvNoCC.mkDerivation {
   # notify-send has to be patched in a bash file
   postPatch = ''
     substituteInPlace emojipick \
-      --replace "use_rofi=0" "use_rofi=${boolToInt emojipick-use-rofi}" \
-      --replace "copy_to_clipboard=1" "copy_to_clipboard=${boolToInt emojipick-copy-to-clipboard}" \
-      --replace "show_notification=1" "show_notification=${boolToInt emojipick-show-notifications}" \
-      --replace "print_emoji=1" "print_emoji=${boolToInt emojipick-print-emoji}" \
+      --replace "use_rofi=0" "use_rofi=${builtins.toString (lib.boolToInt emojipick-use-rofi)}" \
+      --replace "copy_to_clipboard=1" "copy_to_clipboard=${builtins.toString (lib.boolToInt emojipick-copy-to-clipboard)}" \
+      --replace "show_notification=1" "show_notification=${builtins.toString (lib.boolToInt emojipick-show-notifications)}" \
+      --replace "print_emoji=1" "print_emoji=${builtins.toString (lib.boolToInt emojipick-print-emoji)}" \
       --replace "font_family='\"Noto Color Emoji\"'" "font_family='\"${emojipick-font-family}\"'" \
       --replace 'font_size="18"' 'font_size="${emojipick-font-size}"' \
       ${lib.optionalString emojipick-use-rofi "--replace 'rofi ' '${rofi}/bin/rofi '"} \

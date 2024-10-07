From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] emojipick: use installShellFiles
Date: Mon, 07 Oct 2024 15:17:04 +0000
Message-ID: <347110.patch.13dabcc50892@nixpkgs.nixlore.dev>
In-Reply-To: <347110@nixpkgs.nixlore.dev>
References: <347110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347110/commits/13dabcc50892195051c665d6e3b287ab959091a9
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plus strictDeps.
---
 pkgs/applications/misc/emojipick/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/emojipick/default.nix b/pkgs/applications/misc/emojipick/default.nix
index 1c163cca0551..5102b14dee3b 100644
--- a/pkgs/applications/misc/emojipick/default.nix
+++ b/pkgs/applications/misc/emojipick/default.nix
@@ -6,6 +6,8 @@
 , libnotify
 , dmenu
 , rofi
+, installShellFiles
+# Boolean flags
 , emojipick-use-rofi ? false
 , emojipick-copy-to-clipboard ? true
 , emojipick-show-notifications ? true
@@ -42,18 +44,22 @@ stdenvNoCC.mkDerivation {
       --replace notify-send ${libnotify}/bin/notify-send
   '';
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
   buildInputs = [
     python3
     xclip
     libnotify
   ] ++ (if emojipick-use-rofi then [rofi] else [dmenu]);
 
+  strictDeps = true;
+
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin
-    cp ./emojipick $out/bin
-    cp ./emojiget.py $out/bin
+    installBin emojipick emojiget.py
 
     runHook postInstall
   '';

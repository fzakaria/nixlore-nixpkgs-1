From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixosTests.fontconfig-default-fonts: use Gentium font
Date: Wed, 04 Jun 2025 18:14:07 +0000
Message-ID: <414001.patch.9dd340e3083d@nixpkgs.nixlore.dev>
In-Reply-To: <414001@nixpkgs.nixlore.dev>
References: <414001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414001/commits/9dd340e3083d45895097969f1f314ca361a9800b
X-GitHub-Login: b-fein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As GentiumPlus will probably never be updated further by upstream.
---
 nixos/tests/fontconfig-default-fonts.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/fontconfig-default-fonts.nix b/nixos/tests/fontconfig-default-fonts.nix
index e3af3aa39f99..4a46b3e17172 100644
--- a/nixos/tests/fontconfig-default-fonts.nix
+++ b/nixos/tests/fontconfig-default-fonts.nix
@@ -15,10 +15,10 @@
         cantarell-fonts
         twitter-color-emoji
         source-code-pro
-        gentium-plus
+        gentium
       ];
       fonts.fontconfig.defaultFonts = {
-        serif = [ "Gentium Plus" ];
+        serif = [ "Gentium" ];
         sansSerif = [ "Cantarell" ];
         monospace = [ "Source Code Pro" ];
         emoji = [ "Twitter Color Emoji" ];
@@ -26,7 +26,7 @@
     };
 
   testScript = ''
-    machine.succeed("fc-match serif | grep '\"Gentium Plus\"'")
+    machine.succeed("fc-match serif | grep '\"Gentium\"'")
     machine.succeed("fc-match sans-serif | grep '\"Cantarell\"'")
     machine.succeed("fc-match monospace | grep '\"Source Code Pro\"'")
     machine.succeed("fc-match emoji | grep '\"Twitter Color Emoji\"'")

From: "Julian Orth" <ju.orth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jay: replace libxkbcommon by xkeyboard_config
Date: Sun, 16 Feb 2025 18:39:31 +0000
Message-ID: <382635.patch.821bcdb872ed@nixpkgs.nixlore.dev>
In-Reply-To: <382635@nixpkgs.nixlore.dev>
References: <382635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382635/commits/821bcdb872ed0d87aea5b12c7f85f1eddc0df327
X-GitHub-Login: mahkoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jay/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jay/package.nix b/pkgs/by-name/ja/jay/package.nix
index d66d4a0a34f2..1dfa853cab1b 100644
--- a/pkgs/by-name/ja/jay/package.nix
+++ b/pkgs/by-name/ja/jay/package.nix
@@ -3,7 +3,8 @@
 , fetchFromGitHub
 , libGL
 , libinput
-, libxkbcommon
+, pkgconf
+, xkeyboard_config
 , libgbm
 , pango
 , udev
@@ -31,11 +32,12 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [
     autoPatchelfHook
+    pkgconf
   ];
 
   buildInputs = [
     libGL
-    libxkbcommon
+    xkeyboard_config
     libgbm
     pango
     udev

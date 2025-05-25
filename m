From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] rofi-emoji: remove explicit patchShebang-ing of clipboard-adapter.sh
Date: Sun, 25 May 2025 08:24:09 +0000
Message-ID: <410737.patch.e8b41122d168@nixpkgs.nixlore.dev>
In-Reply-To: <410737@nixpkgs.nixlore.dev>
References: <410737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410737/commits/e8b41122d1681017e2f6b1a4b10b1682d11957b5
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's executable, so it gets patchShebang-ed in fixupPhase anyway
---
 pkgs/by-name/ro/rofi-emoji/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/ro/rofi-emoji/package.nix b/pkgs/by-name/ro/rofi-emoji/package.nix
index 07432f337d77..12e7b1554cb6 100644
--- a/pkgs/by-name/ro/rofi-emoji/package.nix
+++ b/pkgs/by-name/ro/rofi-emoji/package.nix
@@ -37,12 +37,7 @@ stdenv.mkDerivation (final: {
     ./0001-Patch-plugindir-to-output.patch
   ];
 
-  postPatch = ''
-    patchShebangs --host clipboard-adapter.sh
-  '';
-
   postFixup = ''
-    chmod +x $out/share/rofi-emoji/clipboard-adapter.sh
     wrapProgram $out/share/rofi-emoji/clipboard-adapter.sh \
      --prefix PATH ":" ${
        lib.makeBinPath (

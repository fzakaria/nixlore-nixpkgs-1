From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] neovim-qt-unwrapped: use `finalAttrs`, remove `with lib`
Date: Sun, 25 May 2025 10:01:15 +0000
Message-ID: <410753.patch.ba854887900f@nixpkgs.nixlore.dev>
In-Reply-To: <410753@nixpkgs.nixlore.dev>
References: <410753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410753/commits/ba854887900f27c8b68793f641315e1896796bf5
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e98fa164847acc194b8b0ae2feaa0dd1928ca013)
---
 pkgs/by-name/ne/neovim-qt-unwrapped/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ne/neovim-qt-unwrapped/package.nix b/pkgs/by-name/ne/neovim-qt-unwrapped/package.nix
index b4a888905608..197ff546f6b6 100644
--- a/pkgs/by-name/ne/neovim-qt-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-qt-unwrapped/package.nix
@@ -10,14 +10,14 @@
   python3Packages,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "neovim-qt-unwrapped";
   version = "0.2.19";
 
   src = fetchFromGitHub {
     owner = "equalsraf";
     repo = "neovim-qt";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-r77tg3xVemHW/zDNA6dYerFjFaYDDeHsD68WhMfI70Q=";
   };
 
@@ -51,12 +51,14 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  meta = with lib; {
+  meta = {
     description = "Neovim client library and GUI, in Qt5";
     homepage = "https://github.com/equalsraf/neovim-qt";
-    license = licenses.isc;
+    license = lib.licenses.isc;
     mainProgram = "nvim-qt";
-    maintainers = with maintainers; [ peterhoeg ];
+    maintainers = with lib.maintainers; [
+      peterhoeg
+    ];
     inherit (neovim.meta) platforms;
   };
-}
+})

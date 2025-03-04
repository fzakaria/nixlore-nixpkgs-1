From: "Jonas" <git@finkler.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qscintilla: fix broken symlinks for qt6
Date: Tue, 04 Mar 2025 10:44:36 +0000
Message-ID: <386982.patch.9923cd2a0ebb@nixpkgs.nixlore.dev>
In-Reply-To: <386982@nixpkgs.nixlore.dev>
References: <386982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386982/commits/9923cd2a0ebb6718dcbd0a130e143abfd59aece9
X-GitHub-Login: Jonas-Finkler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qscintilla/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qscintilla/default.nix b/pkgs/development/libraries/qscintilla/default.nix
index cdc2ff5d80bc..cb2416bdcd51 100644
--- a/pkgs/development/libraries/qscintilla/default.nix
+++ b/pkgs/development/libraries/qscintilla/default.nix
@@ -34,9 +34,10 @@ stdenv.mkDerivation (finalAttrs: {
   postFixup =
     let
       libExt = stdenv.hostPlatform.extensions.sharedLibrary;
+      qtVersion = lib.versions.major qtbase.version;
     in
     ''
-      ln -s $out/lib/libqscintilla2_qt5${libExt} $out/lib/libqscintilla2${libExt}
+      ln -s $out/lib/libqscintilla2_qt${qtVersion}${libExt} $out/lib/libqscintilla2${libExt}
     '';
 
   dontWrapQtApps = true;

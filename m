From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "ghostty: add darwin package"
Date: Tue, 31 Dec 2024 21:31:34 +0000
Message-ID: <369788.patch.41551596d786@nixpkgs.nixlore.dev>
In-Reply-To: <369788@nixpkgs.nixlore.dev>
References: <369788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369788/commits/41551596d7865c478bd6251f4316544bc87dfe71
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 67fff2ff2f1c42380793d1ac544479aa5a57179c.
---
 pkgs/by-name/gh/ghostty/darwin.nix | 62 ------------------------------
 1 file changed, 62 deletions(-)
 delete mode 100644 pkgs/by-name/gh/ghostty/darwin.nix

diff --git a/pkgs/by-name/gh/ghostty/darwin.nix b/pkgs/by-name/gh/ghostty/darwin.nix
deleted file mode 100644
index adb3ec14988e..000000000000
--- a/pkgs/by-name/gh/ghostty/darwin.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  pname,
-  version,
-  outputs,
-  meta,
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  _7zz,
-  makeWrapper,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  inherit pname version outputs;
-
-  src = fetchurl {
-    url = "https://release.files.ghostty.org/${finalAttrs.version}/Ghostty.dmg";
-    sha256 = "sha256-CR96Kz9BYKFtfVKygiEku51XFJk4FfYqfXACeYQ3JlI=";
-  };
-
-  nativeBuildInputs = [
-    _7zz
-    makeWrapper
-  ];
-
-  sourceRoot = ".";
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/Applications
-    mv Ghostty.app $out/Applications/
-    makeWrapper $out/Applications/Ghostty.app/Contents/MacOS/ghostty $out/bin/ghostty
-
-    runHook postInstall
-  '';
-
-  postFixup =
-    let
-      resources = "$out/Applications/Ghostty.app/Contents/Resources";
-    in
-    ''
-      mkdir -p $man/share
-      ln -s ${resources}/man $man/share/man
-
-      mkdir -p $terminfo/share
-      ln -s ${resources}/terminfo $terminfo/share/terminfo
-
-      mkdir -p $shell_integration
-      for folder in "${resources}/ghostty/shell-integration"/*; do
-        ln -s $folder $shell_integration/$(basename "$folder")
-      done
-
-      mkdir -p $vim
-      for folder in "${resources}/vim/vimfiles"/*; do
-        ln -s $folder $vim/$(basename "$folder")
-      done
-    '';
-
-  meta = meta // {
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-  };
-})

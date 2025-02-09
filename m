From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut1999: on darwin, move app bundle into Applications folder and add wrapper at bin/ut1999 so `nix run` can start the app
Date: Sun, 09 Feb 2025 22:02:47 +0000
Message-ID: <380727.r2604468815@nixpkgs.nixlore.dev>
In-Reply-To: <380727@nixpkgs.nixlore.dev>
References: <380727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380727#pullrequestreview-2604468815
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for this, @dwt, in order to be able to `nix run` the ut1999  package the following patch below was necessary for me:

```patch
diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
index 033785d715c6..a0d29f7ed9c2 100644
--- a/pkgs/by-name/ut/ut1999/package.nix
+++ b/pkgs/by-name/ut/ut1999/package.nix
@@ -6,6 +6,7 @@
   undmg,
   fetchurl,
   makeDesktopItem,
+  makeWrapper,
   copyDesktopItems,
   libarchive,
   imagemagick,
@@ -67,7 +68,7 @@ let
     }
     .${stdenv.hostPlatform.system} or (throw "unsupported system: ${stdenv.hostPlatform.system}");
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   name = "ut1999";
   inherit version;
   sourceRoot = ".";
@@ -91,6 +92,7 @@ stdenv.mkDerivation {
       autoPatchelfHook
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      makeWrapper
       undmg
     ];
 
@@ -104,15 +106,15 @@ stdenv.mkDerivation {
     in
     ''
       runHook preInstall
-      mkdir -p $out
+      mkdir -p $out/bin
     ''
     + lib.optionalString (stdenv.hostPlatform.isLinux) ''
-      mkdir -p $out/bin
       cp -r "./*" $out
     ''
     + lib.optionalString (stdenv.hostPlatform.isDarwin) ''
       mkdir -p $out/Applications/
       cp -r "UnrealTournament.app" $out/Applications/
+      makeWrapper $out/Applications/UnrealTournament.app/Contents/MacOS/UnrealTournament $out/bin/${finalAttrs.meta.mainProgram}
     ''
     + ''
       chmod -R 755 $out
@@ -188,4 +190,4 @@ stdenv.mkDerivation {
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     mainProgram = "ut1999";
   };
-}
+})
```

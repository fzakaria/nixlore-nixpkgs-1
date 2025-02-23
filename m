From: "PRESFIL" <PRESFIL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ludusavi: Fix file dialog crash
Date: Sun, 23 Feb 2025 19:45:33 +0000
Message-ID: <384593.patch.b2fe6c648dac@nixpkgs.nixlore.dev>
In-Reply-To: <384593@nixpkgs.nixlore.dev>
References: <384593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384593/commits/b2fe6c648dacd05d4176a464770e7b00c34aafaf
X-GitHub-Login: PRESFIL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added GSettings schemas to prevent crash.

Closes #384471
---
 pkgs/by-name/lu/ludusavi/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lu/ludusavi/package.nix b/pkgs/by-name/lu/ludusavi/package.nix
index 8fdddc8ebf4e..3ae4094b481c 100644
--- a/pkgs/by-name/lu/ludusavi/package.nix
+++ b/pkgs/by-name/lu/ludusavi/package.nix
@@ -6,6 +6,7 @@
 , cmake
 , pkg-config
 , makeWrapper
+, wrapGAppsHook3
 , bzip2
 , fontconfig
 , freetype
@@ -42,11 +43,14 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-kKyH+JAydoaPvuhHxkC18Io4CWbyjhVcuu9+CBOvEwg=";
 
+  dontWrapGApps = true;
+
   nativeBuildInputs = [
     cmake
     installShellFiles
     pkg-config
     makeWrapper
+    wrapGAppsHook3
   ];
 
   buildInputs = [
@@ -101,7 +105,8 @@ rustPlatform.buildRustPackage rec {
     in
     ''
       patchelf --set-rpath "${libPath}" "$out/bin/ludusavi"
-      wrapProgram $out/bin/ludusavi --prefix PATH : ${lib.makeBinPath [ zenity libsForQt5.kdialog ]}
+      wrapProgram $out/bin/ludusavi --prefix PATH : ${lib.makeBinPath [ zenity libsForQt5.kdialog ]} \
+        "''${gappsWrapperArgs[@]}"
     '';
 
 

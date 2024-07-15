From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lime3ds: 2114 -> 2115
Date: Mon, 15 Jul 2024 13:27:19 +0000
Message-ID: <327370.patch.27acd6ca49fd@nixpkgs.nixlore.dev>
In-Reply-To: <327370@nixpkgs.nixlore.dev>
References: <327370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327370/commits/27acd6ca49fdc4df682604945068d92623629835
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lime3ds/package.nix | 36 +++++++++++++++--------------
 1 file changed, 19 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/li/lime3ds/package.nix b/pkgs/by-name/li/lime3ds/package.nix
index a030ea300272..a7317837d2d3 100644
--- a/pkgs/by-name/li/lime3ds/package.nix
+++ b/pkgs/by-name/li/lime3ds/package.nix
@@ -39,18 +39,20 @@
 , enableCubeb ? true , cubeb
 , useDiscordRichPresence ? false , rapidjson
 }: let
+  inherit (lib) optional optionals cmakeBool optionalString getLib makeLibraryPath;
+
   compat-list = fetchurl {
     name = "lime3ds-compat-list";
-    url = "https://raw.githubusercontent.com/Lime3DS/compatibility-list/b0c8b6b80d716db6b957ba103c7a9e17ead24d55/compatibility_list.json";
-    hash = "sha256-2wNqtorcQo3o09tisikW+cj6cVLLQEiJ1Zcai5ptGEU=";
+    url = "https://raw.githubusercontent.com/Lime3DS/compatibility-list/fa9d49d22e698df2f238e53f2b34acda08b947f6/compatibility_list.json";
+    hash = "sha256-dNZuU8uFXJ5gw/rmtF6bAjtrvVBXP8aUNXVdBY1dT34=";
   };
 in stdenv.mkDerivation (finalAttrs: {
   pname = "lime3ds";
-  version = "2114";
+  version = "2115";
 
   src = fetchzip {
     url = "https://github.com/Lime3DS/Lime3DS/releases/download/${finalAttrs.version}/lime3ds-unified-source-${finalAttrs.version}.tar.xz";
-    hash = "sha256-PGrKh10dBFAWn37G8m/2/ymqcgtAuxB+5Xib0FI+IMQ=";
+    hash = "sha256-sYdYuMl+22vZRU+qX7E/TZO2sTJELkqKS56RoU/6oME=";
   };
 
   nativeBuildInputs = [
@@ -88,14 +90,14 @@ in stdenv.mkDerivation (finalAttrs: {
     xorg.libX11
     xorg.libXext
     zstd
-  ] ++ lib.optionals enableQt (with kdePackages; [
+  ] ++ optionals enableQt (with kdePackages; [
     qtbase
     qtmultimedia
     qttools
     qtwayland
-  ]) ++ lib.optionals enableQtTranslations [kdePackages.qttools]
-  ++ lib.optionals enableCubeb [cubeb]
-  ++ lib.optional useDiscordRichPresence rapidjson;
+  ]) ++ optionals enableQtTranslations [kdePackages.qttools]
+  ++ optionals enableCubeb [cubeb]
+  ++ optional useDiscordRichPresence rapidjson;
 
   postPatch = ''
     # Fix file not found when looking in var/empty instead of opt
@@ -112,24 +114,24 @@ in stdenv.mkDerivation (finalAttrs: {
 
     # Add gamemode
     substituteInPlace externals/gamemode/include/gamemode_client.h \
-      --replace-fail "libgamemode.so.0" "${lib.getLib gamemode}/lib/libgamemode.so.0"
+      --replace-fail "libgamemode.so.0" "${getLib gamemode}/lib/libgamemode.so.0"
   '';
 
   postInstall = let
-    libs = lib.makeLibraryPath [ vulkan-loader ];
-  in lib.optionalString enableSdl2Frontend ''
+    libs = makeLibraryPath [ vulkan-loader ];
+  in optionalString enableSdl2Frontend ''
     for binfile in lime3ds-gui lime3ds-cli lime3ds-room
     do
       wrapProgram "$out/bin/$binfile" \
         --prefix LD_LIBRARY_PATH : ${libs}
-      '' + lib.optionalString enableQt ''
+      '' + optionalString enableQt ''
       qtWrapperArgs+=(
         --prefix LD_LIBRARY_PATH : ${libs}
       )
     done
   '';
 
-  cmakeFlags = with lib; [
+  cmakeFlags = [
     (cmakeBool "CITRA_USE_PRECOMPILED_HEADERS" false)
     (cmakeBool "ENABLE_QT_TRANSLATION" enableQtTranslations)
     (cmakeBool "USE_SYSTEM_LIBS" true)
@@ -145,12 +147,12 @@ in stdenv.mkDerivation (finalAttrs: {
     (cmakeBool "USE_DISCORD_PRESENCE" useDiscordRichPresence)
   ];
 
-  meta = with lib; {
+  meta = {
     description = "A Nintendo 3DS emulator based on Citra";
     homepage = "https://github.com/Lime3DS/Lime3DS";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ arthsmn ];
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ arthsmn ];
     mainProgram = if enableQt then "lime3ds-gui" else "lime3ds-cli";
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
 })

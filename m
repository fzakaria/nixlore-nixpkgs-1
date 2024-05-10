From: "Tomo" <68489118+tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] discord-gamesdk: move to pkgs/by-name
Date: Fri, 10 May 2024 17:49:33 +0000
Message-ID: <310649.patch.9e50f5eab70c@nixpkgs.nixlore.dev>
In-Reply-To: <310649@nixpkgs.nixlore.dev>
References: <310649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310649/commits/9e50f5eab70ce6b87d1e72287231bb8b19cd12c0
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/discord-gamesdk/package.nix   | 46 +++++++++++++++++++
 .../libraries/discord-gamesdk/default.nix     | 46 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 46 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/di/discord-gamesdk/package.nix
 delete mode 100644 pkgs/development/libraries/discord-gamesdk/default.nix

diff --git a/pkgs/by-name/di/discord-gamesdk/package.nix b/pkgs/by-name/di/discord-gamesdk/package.nix
new file mode 100644
index 000000000000..86e1a70accde
--- /dev/null
+++ b/pkgs/by-name/di/discord-gamesdk/package.nix
@@ -0,0 +1,46 @@
+{ lib
+, stdenv
+, fetchzip
+, autoPatchelfHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "discord-gamesdk";
+  version = "3.2.1";
+
+  src = fetchzip {
+    url = "https://dl-game-sdk.discordapp.net/${version}/discord_game_sdk.zip";
+    sha256 = "sha256-83DgL9y3lHLLJ8vgL3EOVk2Tjcue64N+iuDj/UpSdLc=";
+    stripRoot = false;
+  };
+
+  outputs = [ "out" "dev" ];
+
+  buildInputs = [ (stdenv.cc.cc.libgcc or null) ];
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  installPhase =
+    let
+      processor = stdenv.hostPlatform.uname.processor;
+      sharedLibrary = stdenv.hostPlatform.extensions.sharedLibrary;
+    in
+    ''
+      runHook preInstall
+
+      install -Dm555 lib/${processor}/discord_game_sdk${sharedLibrary} $out/lib/discord_game_sdk${sharedLibrary}
+
+      install -Dm444 c/discord_game_sdk.h $dev/lib/include/discord_game_sdk.h
+
+      runHook postInstall
+    '';
+
+  meta = with lib; {
+    homepage = "https://discord.com/developers/docs/game-sdk/sdk-starter-guide";
+    description = "Library to allow other programs to interact with the Discord desktop application";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ tomodachi94 ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" "x86_64-windows" ];
+  };
+}
diff --git a/pkgs/development/libraries/discord-gamesdk/default.nix b/pkgs/development/libraries/discord-gamesdk/default.nix
deleted file mode 100644
index 86e1a70accde..000000000000
--- a/pkgs/development/libraries/discord-gamesdk/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ lib
-, stdenv
-, fetchzip
-, autoPatchelfHook
-}:
-
-stdenv.mkDerivation rec {
-  pname = "discord-gamesdk";
-  version = "3.2.1";
-
-  src = fetchzip {
-    url = "https://dl-game-sdk.discordapp.net/${version}/discord_game_sdk.zip";
-    sha256 = "sha256-83DgL9y3lHLLJ8vgL3EOVk2Tjcue64N+iuDj/UpSdLc=";
-    stripRoot = false;
-  };
-
-  outputs = [ "out" "dev" ];
-
-  buildInputs = [ (stdenv.cc.cc.libgcc or null) ];
-
-  nativeBuildInputs = [ autoPatchelfHook ];
-
-  installPhase =
-    let
-      processor = stdenv.hostPlatform.uname.processor;
-      sharedLibrary = stdenv.hostPlatform.extensions.sharedLibrary;
-    in
-    ''
-      runHook preInstall
-
-      install -Dm555 lib/${processor}/discord_game_sdk${sharedLibrary} $out/lib/discord_game_sdk${sharedLibrary}
-
-      install -Dm444 c/discord_game_sdk.h $dev/lib/include/discord_game_sdk.h
-
-      runHook postInstall
-    '';
-
-  meta = with lib; {
-    homepage = "https://discord.com/developers/docs/game-sdk/sdk-starter-guide";
-    description = "Library to allow other programs to interact with the Discord desktop application";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ tomodachi94 ];
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" "x86_64-windows" ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7aa15fb1b27..31c8d9ad3f1b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20566,8 +20566,6 @@ with pkgs;
 
   directfb = callPackage ../development/libraries/directfb { };
 
-  discord-gamesdk = callPackage ../development/libraries/discord-gamesdk { };
-
   discord-rpc = callPackage ../development/libraries/discord-rpc {
     inherit (darwin.apple_sdk.frameworks) AppKit;
   };

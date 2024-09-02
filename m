From: "Varun Narravula" <varun@snare.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] armcord: 3.2.8 -> 3.3.0
Date: Mon, 02 Sep 2024 20:50:29 +0000
Message-ID: <339109.patch.5066c6dcc01e@nixpkgs.nixlore.dev>
In-Reply-To: <339109@nixpkgs.nixlore.dev>
References: <339109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339109/commits/5066c6dcc01eb11771de4b0685d33c422ee8b549
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/armcord/default.nix         | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/armcord/default.nix b/pkgs/applications/networking/instant-messengers/armcord/default.nix
index 4d07c850986e..659025d6538a 100644
--- a/pkgs/applications/networking/instant-messengers/armcord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/armcord/default.nix
@@ -3,27 +3,27 @@
 , fetchFromGitHub
 , pnpm
 , nodejs
-, electron_30
+, electron_31
 , makeWrapper
 , copyDesktopItems
 , makeDesktopItem
 }:
 stdenv.mkDerivation rec {
   pname = "armcord";
-  version = "3.2.8";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "ArmCord";
     repo = "ArmCord";
     rev = "v${version}";
-    hash = "sha256-H/Y3xA7gE24UsUkrxmrRFSvs16qZCVxli9vdnt7ihi8=";
+    hash = "sha256-nVirmGgR5yssMRXFUialMjTTSEa5nVNtue207eYUJCg=";
   };
 
   nativeBuildInputs = [ pnpm.configHook nodejs makeWrapper copyDesktopItems ];
 
   pnpmDeps = pnpm.fetchDeps {
     inherit pname version src;
-    hash = "sha256-hYp1XbWQL5NbIzzUSnZ7y7V+vYQmymRNo+EiSjn5d9E=";
+    hash = "sha256-ETnTWErdOIdcyK/v42bx+dFPPt+Lc0Lxyzo+RpxvEjU=";
   };
 
   ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
@@ -35,8 +35,8 @@ stdenv.mkDerivation rec {
 
     npm exec electron-builder -- \
       --dir \
-      -c.electronDist="${electron_30.dist}" \
-      -c.electronVersion="${electron_30.version}"
+      -c.electronDist="${electron_31.dist}" \
+      -c.electronVersion="${electron_31.version}"
 
     runHook postBuild
   '';
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
 
     install -Dm644 "build/icon.png" "$out/share/icons/hicolor/256x256/apps/armcord.png"
 
-    makeShellWrapper "${lib.getExe electron_30}" "$out/bin/armcord" \
+    makeShellWrapper "${lib.getExe electron_31}" "$out/bin/armcord" \
       --add-flags "$out/share/lib/armcord/resources/app.asar" \
       "''${gappsWrapperArgs[@]}" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \

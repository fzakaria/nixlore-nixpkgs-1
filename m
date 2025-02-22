From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] obs-studio-plugins.obs-replay-source: refactor
Date: Sat, 22 Feb 2025 14:55:43 +0000
Message-ID: <384264.patch.2ba5678083eb@nixpkgs.nixlore.dev>
In-Reply-To: <384264@nixpkgs.nixlore.dev>
References: <384264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384264/commits/2ba5678083eb36ea3cd8e67c14cfe65b28383cce
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../obs-studio/plugins/obs-replay-source.nix    | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-replay-source.nix b/pkgs/applications/video/obs-studio/plugins/obs-replay-source.nix
index 8d5edcc38c49..63bcb70e5d58 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-replay-source.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-replay-source.nix
@@ -20,6 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [ cmake ];
+
   buildInputs = [
     libcaption
     obs-studio
@@ -27,19 +28,19 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    mkdir -p "$out/lib" "$out/share"
-    mv "$out/obs-plugins/64bit" "$out/lib/obs-plugins"
-    rm -rf "$out/obs-plugins"
-    mv "$out/data" "$out/share/obs"
+    mkdir -p $out/lib $out/share
+    mv $out/obs-plugins/64bit $out/lib/obs-plugins
+    rm -rf $out/obs-plugins
+    mv $out/data $out/share/obs
   '';
 
   dontWrapQtApps = true;
 
-  meta = with lib; {
+  meta = {
     description = "Replay source for OBS studio";
     homepage = "https://github.com/exeldro/obs-replay-source";
-    license = licenses.gpl2Only;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ pschmitt ];
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ pschmitt ];
   };
 })

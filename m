From: "Richard Annand" <richard@ohheyrj.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ps-remote-play: init at 8.0.0
Date: Sun, 18 May 2025 00:08:23 +0000
Message-ID: <408206.patch.998d320b7ab2@nixpkgs.nixlore.dev>
In-Reply-To: <408206@nixpkgs.nixlore.dev>
References: <408206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408206/commits/998d320b7ab2e88b9d321f3296d6597153cf9036
X-GitHub-Login: ohheyrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/ps-remote-play/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ps/ps-remote-play/package.nix b/pkgs/by-name/ps/ps-remote-play/package.nix
index c261a2f2c94b..22a3889b9925 100644
--- a/pkgs/by-name/ps/ps-remote-play/package.nix
+++ b/pkgs/by-name/ps/ps-remote-play/package.nix
@@ -14,8 +14,8 @@ stdenvNoCC.mkDerivation {
   pname = "ps-remote-play";
   version = "8.0.0";
   src = fetchurl {
-    url = "https://remoteplay.dl.playstation.net/remoteplay/module/mac/RemotePlayInstaller.pkg";
-    sha256 = "sha256-+iyK9RcaFLqVlRZaHMGxxlMpxkGgCuP+zzW12xOjms4=";
+    url = "https://web.archive.org/web/20250519143727/https://remoteplay.dl.playstation.net/remoteplay/module/mac/RemotePlayInstaller.pkg";
+    hash = "sha256-+iyK9RcaFLqVlRZaHMGxxlMpxkGgCuP+zzW12xOjms4=";
   };
   buildInputs = [
     _7zz
@@ -44,11 +44,12 @@ stdenvNoCC.mkDerivation {
     "${placeholder "out"}/Applications/RemotePlay.app/Contents/Info.plist"
   ];
   doInstallCheck = true;
-  meta = with lib; {
+  meta = {
     homepage = "https://remoteplay.dl.playstation.net/remoteplay/lang/gb/";
-    maintainers = [ maintainers.ohheyrj ];
+    maintainers = with lib.maintainers; [ ohheyrj ];
     description = "PS Remote Play is a free app that lets you stream and play your PS5 or PS4 games on compatible devices like smartphones, tablets, PCs, and Macs, allowing you to game remotely over Wi-Fi or mobile data.";
-    license = licenses.unfree;
-    platforms = platforms.darwin;
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.darwin;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 }

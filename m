From: "nayeko" <196556004+nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] android-tools: format
Date: Sat, 15 Feb 2025 18:17:01 +0000
Message-ID: <382382.patch.a5580f68aaab@nixpkgs.nixlore.dev>
In-Reply-To: <382382@nixpkgs.nixlore.dev>
References: <382382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382382/commits/a5580f68aaab50fdee2625dd0511dcc8c882b6e4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/android-tools/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
index 95af0ed528ce..dc02d033ce7d 100644
--- a/pkgs/tools/misc/android-tools/default.nix
+++ b/pkgs/tools/misc/android-tools/default.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation rec {
     perl
     go
   ];
+
   buildInputs = [
     protobuf
     zlib
@@ -48,13 +49,14 @@ stdenv.mkDerivation rec {
     libusb1
     pcre2
   ];
+
   propagatedBuildInputs = [ pythonEnv ];
 
   preConfigure = ''
     export GOCACHE=$TMPDIR/go-cache
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Android SDK platform tools";
     longDescription = ''
       Android SDK Platform-Tools is a component for the Android SDK. It
@@ -74,11 +76,11 @@ stdenv.mkDerivation rec {
     # https://developer.android.com/studio/command-line#tools-platform
     # https://developer.android.com/studio/releases/platform-tools
     homepage = "https://github.com/nmeum/android-tools";
-    license = with licenses; [
+    license = with lib.licenses; [
       asl20
       unicode-dfs-2015
     ];
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ primeos ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ primeos ];
   };
 }

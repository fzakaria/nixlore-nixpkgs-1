From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/42] tic-80: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:20:02 +0000
Message-ID: <579597.patch.a1a1cdb1cb2c@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/a1a1cdb1cb2ce2a55658bd542adb39881d37d621
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027092002.TLwHvViJ-icVBIM7qUd_fjmnTq9aDkmbNFXsOVVclKY@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/ti/tic-80/package.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ti/tic-80/package.nix b/pkgs/by-name/ti/tic-80/package.nix
index c4dc99de6938..2d74b7088dbc 100644
--- a/pkgs/by-name/ti/tic-80/package.nix
+++ b/pkgs/by-name/ti/tic-80/package.nix
@@ -68,14 +68,18 @@ stdenv.mkDerivation {
       "BUILD_WITH_ALL"
     ]);
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p "$out"/Applications/TIC-80.app/Contents/{MacOS,Resources}
-    cp bin/tic80 "$out"/Applications/TIC-80.app/Contents/MacOS/tic80
-    cp macosx/tic80.plist "$out"/Applications/TIC-80.app/Contents/Info.plist
-    cp macosx/tic80.icns "$out"/Applications/TIC-80.app/Contents/Resources/tic80.icns
-    mkdir -p "$out"/bin
-    ln -s "$out"/Applications/TIC-80.app/Contents/MacOS/tic80 "$out"/bin/tic80
-  '';
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm644 linux/com.tic80.TIC_80.metainfo.xml -t "$out"/share/metainfo
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p "$out"/Applications/TIC-80.app/Contents/{MacOS,Resources}
+      cp bin/tic80 "$out"/Applications/TIC-80.app/Contents/MacOS/tic80
+      cp macosx/tic80.plist "$out"/Applications/TIC-80.app/Contents/Info.plist
+      cp macosx/tic80.icns "$out"/Applications/TIC-80.app/Contents/Resources/tic80.icns
+      mkdir -p "$out"/bin
+      ln -s "$out"/Applications/TIC-80.app/Contents/MacOS/tic80 "$out"/bin/tic80
+    '';
 
   nativeBuildInputs = [
     cmake

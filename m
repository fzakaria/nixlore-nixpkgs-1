From: "Hoang Nguyen" <folliekazetani@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keepassxc: symlink CLI programs to bin output on Darwin
Date: Wed, 19 Mar 2025 18:07:11 +0000
Message-ID: <391340.patch.586a0dbd76da@nixpkgs.nixlore.dev>
In-Reply-To: <391340@nixpkgs.nixlore.dev>
References: <391340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391340/commits/586a0dbd76daf77646d4638ae04fc25c437c7f99
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/359061.
---
 pkgs/applications/misc/keepassxc/default.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/keepassxc/default.nix b/pkgs/applications/misc/keepassxc/default.nix
index 4e0a53397944..42d69a6f863c 100644
--- a/pkgs/applications/misc/keepassxc/default.nix
+++ b/pkgs/applications/misc/keepassxc/default.nix
@@ -110,11 +110,20 @@ stdenv.mkDerivation rec {
       wrapQtApp "$out/Applications/KeePassXC.app/Contents/MacOS/KeePassXC"
     '';
 
-  # See https://github.com/keepassxreboot/keepassxc/blob/cd7a53abbbb81e468efb33eb56eefc12739969b8/src/browser/NativeMessageInstaller.cpp#L317
-  postInstall = lib.optionalString withKeePassBrowser ''
-    mkdir -p "$out/lib/mozilla/native-messaging-hosts"
-    substituteAll "${./firefox-native-messaging-host.json}" "$out/lib/mozilla/native-messaging-hosts/org.keepassxc.keepassxc_browser.json"
-  '';
+  postInstall = lib.concatLines [
+    (lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p "$out/bin"
+      for program in keepassxc-cli keepassxc-proxy; do
+        ln -s "$out/Applications/KeePassXC.app/Contents/MacOS/$program" "$out/bin/$program"
+      done
+    '')
+
+    # See https://github.com/keepassxreboot/keepassxc/blob/cd7a53abbbb81e468efb33eb56eefc12739969b8/src/browser/NativeMessageInstaller.cpp#L317
+    (lib.optionalString withKeePassBrowser ''
+      mkdir -p "$out/lib/mozilla/native-messaging-hosts"
+      substituteAll "${./firefox-native-messaging-host.json}" "$out/lib/mozilla/native-messaging-hosts/org.keepassxc.keepassxc_browser.json"
+    '')
+  ];
 
   buildInputs =
     [

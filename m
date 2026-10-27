From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/42] furnace: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:36 +0000
Message-ID: <579597.patch.bc7105d388fe@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/bc7105d388fe0ac8d710388f919b53b0b5c992cf
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/fu/furnace/package.nix | 32 +++++++++++++++++------------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/fu/furnace/package.nix b/pkgs/by-name/fu/furnace/package.nix
index 5a37b6718bf3..a78b9db3dd06 100644
--- a/pkgs/by-name/fu/furnace/package.nix
+++ b/pkgs/by-name/fu/furnace/package.nix
@@ -97,21 +97,27 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "FORCE_APPLE_BIN" true)
   ];
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # Normal CMake install phase on Darwin only installs the binary, the user is expected to use CPack to build a
-    # bundle. That adds alot of overhead for not much benefit (CPack is currently abit broken, and needs impure access
-    # to /usr/bin/hdiutil). So we'll manually assemble & install everything instead.
+  # only git checkouts contain the AppStream info
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      mkdir -p $out/share/metainfo
+      { cat ../res/furnace.appdata.xml.in; echo '</component>'; } > $out/share/metainfo/org.tildearrow.furnace.metainfo.xml
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # Normal CMake install phase on Darwin only installs the binary, the user is expected to use CPack to build a
+      # bundle. That adds alot of overhead for not much benefit (CPack is currently abit broken, and needs impure access
+      # to /usr/bin/hdiutil). So we'll manually assemble & install everything instead.
 
-    mkdir -p $out/{Applications/Furnace.app/Contents/{MacOS,Resources},share/{,doc,licenses}/furnace}
-    mv $out/{bin,Applications/Furnace.app/Contents/MacOS}/furnace
-    makeWrapper $out/{Applications/Furnace.app/Contents/MacOS,bin}/furnace
+      mkdir -p $out/{Applications/Furnace.app/Contents/{MacOS,Resources},share/{,doc,licenses}/furnace}
+      mv $out/{bin,Applications/Furnace.app/Contents/MacOS}/furnace
+      makeWrapper $out/{Applications/Furnace.app/Contents/MacOS,bin}/furnace
 
-    install -m644 {../res,$out/Applications/Furnace.app/Contents}/Info.plist
-    install -m644 ../res/icon.icns $out/Applications/Furnace.app/Contents/Resources/Furnace.icns
-    install -m644 {..,$out/share/licenses/furnace}/LICENSE
-    cp -r ../papers $out/share/doc/furnace/
-    cp -r ../demos $out/share/furnace/
-  '';
+      install -m644 {../res,$out/Applications/Furnace.app/Contents}/Info.plist
+      install -m644 ../res/icon.icns $out/Applications/Furnace.app/Contents/Resources/Furnace.icns
+      install -m644 {..,$out/share/licenses/furnace}/LICENSE
+      cp -r ../papers $out/share/doc/furnace/
+      cp -r ../demos $out/share/furnace/
+    '';
 
   passthru = {
     updateScript = ./update.sh;

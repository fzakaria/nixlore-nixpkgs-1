From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] simple64: use patchelf instead of LD_LIBRARY_PATH
Date: Sun, 05 Jan 2025 15:29:42 +0000
Message-ID: <371154.patch.79394ca10891@nixpkgs.nixlore.dev>
In-Reply-To: <371154@nixpkgs.nixlore.dev>
References: <371154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371154/commits/79394ca10891d773a56299a68814e6435ee50546
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simple64/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/si/simple64/package.nix b/pkgs/by-name/si/simple64/package.nix
index f98cc8732692..b593ec22dcc1 100644
--- a/pkgs/by-name/si/simple64/package.nix
+++ b/pkgs/by-name/si/simple64/package.nix
@@ -71,8 +71,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontUseCmakeConfigure = true;
 
-  dontWrapQtApps = true;
-
   buildPhase = ''
     runHook preInstall
 
@@ -89,9 +87,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     install -Dm644 ./simple64-gui/icons/simple64.svg -t $out/share/icons/hicolor/scalable/apps/
 
-    makeWrapper $out/share/simple64/simple64-gui $out/bin/simple64-gui \
-        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]} \
-        "''${qtWrapperArgs[@]}"
+    patchelf $out/share/simple64/simple64-gui \
+      --add-needed libvulkan.so.1 --add-rpath ${lib.makeLibraryPath [ vulkan-loader ]}
+
+    ln -s $out/share/simple64/simple64-gui $out/bin/simple64-gui
 
     runHook postInstall
   '';

From: "Fl1tzi" <git@fl1tzi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cosmic-comp: optional useXWayland
Date: Sat, 20 Jan 2024 21:04:12 +0000
Message-ID: <282410.patch.b3545466200e@nixpkgs.nixlore.dev>
In-Reply-To: <282410@nixpkgs.nixlore.dev>
References: <282410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282410/commits/b3545466200ee35b5bba63fc261037f3755eb8d6
X-GitHub-Login: Fl1tzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fl1tzi <git@fl1tzi.com>
---
 pkgs/by-name/co/cosmic-comp/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-comp/package.nix b/pkgs/by-name/co/cosmic-comp/package.nix
index 29864f1cd8d0..cfe8d9defc81 100644
--- a/pkgs/by-name/co/cosmic-comp/package.nix
+++ b/pkgs/by-name/co/cosmic-comp/package.nix
@@ -12,6 +12,7 @@
 , xwayland
 , wayland
 , xorg
+, useXWayland ? true
 }:
 
 rustPlatform.buildRustPackage {
@@ -56,11 +57,13 @@ rustPlatform.buildRustPackage {
   # These libraries are only used by the X11 backend, which will not
   # be the common case, so just make them available, don't link them.
   postInstall = ''
-    wrapProgram $out/bin/cosmic-comp \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
+    wrapProgramArgs=(--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
         xorg.libX11 xorg.libXcursor xorg.libXi xorg.libXrandr
-      ]} \
-      --prefix PATH : ${lib.makeBinPath [ xwayland ]}
+    ]})
+  '' + lib.optionalString useXWayland ''
+    wrapProgramArgs+=(--prefix PATH : ${lib.makeBinPath [ xwayland ]})
+  '' + ''
+    wrapProgram $out/bin/cosmic-comp "''${wrapProgramArgs[@]}"
   '';
 
   meta = with lib; {

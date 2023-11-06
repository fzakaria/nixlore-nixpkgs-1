From: "silverdev2482" <fidget1206@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Factorio: Add Hugepages support
Date: Mon, 06 Nov 2023 18:03:30 +0000
Message-ID: <265887.patch.2e683ee00535@nixpkgs.nixlore.dev>
In-Reply-To: <265887@nixpkgs.nixlore.dev>
References: <265887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265887/commits/2e683ee005352ecda58e18a951092c0c0e56cea7
X-GitHub-Login: Silverdev2482
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/default.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
index 7851cd6e8d1e..1f4a018a723f 100644
--- a/pkgs/games/factorio/default.nix
+++ b/pkgs/games/factorio/default.nix
@@ -15,6 +15,7 @@
 , libxkbcommon
 , makeDesktopItem
 , makeWrapper
+, mimalloc
 , releaseType
 , stdenv
 , wayland
@@ -24,6 +25,7 @@
 , username ? ""
 , token ? "" # get/reset token at https://factorio.com/profile
 , experimental ? false # true means to always use the latest branch
+, useHugePages ? true # enable hugepages patches
 , ...
 } @ args:
 
@@ -204,7 +206,7 @@ let
 
   releases = rec {
     headless = base;
-    demo = base // {
+    demo = base // rec {
 
       nativeBuildInputs = [ makeWrapper ];
       buildInputs = [ libpulseaudio ];
@@ -225,9 +227,19 @@ let
         wayland
       ];
 
+      optimizationArgs =  ''
+        --prefix LD_PRELOAD : ${mimalloc}/lib/libmimalloc.so       \
+        --set MIMALLOC_DECOMMIT_DELAY 10000                        \
+        --set MIMALLOC_SHOW_STATS 1                                \
+        --set MIMALLOC_SHOW_ERRORS 1                               \
+        --set HUGETLB_MORECORE thp                                 \
+        --set MIMALLOC_ALLOW_LARGE_OS_PAGES 1                      \
+      '';
+
       installPhase = base.installPhase + ''
         wrapProgram $out/bin/factorio                                \
           --prefix LD_LIBRARY_PATH : /run/opengl-driver/lib:$libPath \
+          ${lib.optionalString useHugePages optimizationArgs}        \
           --run "$out/share/factorio/update-config.sh"               \
           --argv0 ""                                                 \
           --add-flags "-c \$HOME/.factorio/config.cfg"               \

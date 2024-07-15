From: "RMT" <d.rong@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoom-us: fixup ZoomWebviewHost cannot launch
Date: Mon, 15 Jul 2024 06:10:35 +0000
Message-ID: <327271.patch.46877fd93276@nixpkgs.nixlore.dev>
In-Reply-To: <327271@nixpkgs.nixlore.dev>
References: <327271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327271/commits/46877fd9327611c6eda5f9826a2192ac4fb6e03e
X-GitHub-Login: RMTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/zoom-us/default.nix       | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index 2fe3b8b7a3f4..03346469d2cd 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -158,7 +158,7 @@ stdenv.mkDerivation rec {
     substituteInPlace $out/share/applications/Zoom.desktop \
         --replace "Exec=/usr/bin/zoom" "Exec=$out/bin/zoom"
 
-    for i in aomhost zopen zoom ZoomLauncher; do
+    for i in aomhost zopen zoom ZoomLauncher ZoomWebviewHost; do
       patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/opt/zoom/$i
     done
 
@@ -168,6 +168,10 @@ stdenv.mkDerivation rec {
     makeWrapper $out/opt/zoom/.zoom $out/opt/zoom/zoom \
       --prefix LD_LIBRARY_PATH ":" ${libs}
 
+    mv $out/opt/zoom/ZoomWebviewHost $out/opt/zoom/.ZoomWebviewHost
+    makeWrapper $out/opt/zoom/.ZoomWebviewHost $out/opt/zoom/ZoomWebviewHost \
+      --prefix LD_LIBRARY_PATH ":" ${libs}
+
     rm $out/bin/zoom
     # Zoom expects "zopen" executable (needed for web login) to be present in CWD. Or does it expect
     # everybody runs Zoom only after cd to Zoom package directory? Anyway, :facepalm:

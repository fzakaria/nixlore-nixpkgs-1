From: "Luke Worth" <luke.worth@bellroy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] refactor(chromium-bin): inline appName
Date: Fri, 05 Jul 2024 01:09:49 +0000
Message-ID: <324701.patch.7b73e255ed6e@nixpkgs.nixlore.dev>
In-Reply-To: <324701@nixpkgs.nixlore.dev>
References: <324701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324701/commits/7b73e255ed6e67199fe467f7408b5361a02d1c54
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/chromium-bin/default.nix             | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium-bin/default.nix b/pkgs/applications/networking/browsers/chromium-bin/default.nix
index dd03ace5b213..752f93143fc6 100644
--- a/pkgs/applications/networking/browsers/chromium-bin/default.nix
+++ b/pkgs/applications/networking/browsers/chromium-bin/default.nix
@@ -21,7 +21,6 @@ let
     sha25 = "";
     version = "";
   };
-  appName = "Chromium";
 in
 stdenv.mkDerivation rec {
   pname = "chromium-bin";
@@ -35,8 +34,8 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p "$out/bin" "$out/Applications"
-    mv -t "$out/Applications/" "${appName}.app/"
-    makeWrapper "$out/Applications/${appName}.app/Contents/MacOS/${appName}" "$out/bin/${pname}"
+    mv -t "$out/Applications/" "Chromium.app/"
+    makeWrapper "$out/Applications/Chromium.app/Contents/MacOS/Chromium" "$out/bin/${pname}"
   '';
 
   meta = {

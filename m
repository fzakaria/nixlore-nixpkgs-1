From: "Luke Worth" <luke.worth@bellroy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] refactor(chromium-bin): simplify installPhase
Date: Fri, 05 Jul 2024 01:09:43 +0000
Message-ID: <324701.patch.06bea2ffa87e@nixpkgs.nixlore.dev>
In-Reply-To: <324701@nixpkgs.nixlore.dev>
References: <324701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324701/commits/06bea2ffa87e7cad85e74d66b81c282876fa692c
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/chromium-bin/default.nix    | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium-bin/default.nix b/pkgs/applications/networking/browsers/chromium-bin/default.nix
index c3d31c99d184..774f8d7909ef 100644
--- a/pkgs/applications/networking/browsers/chromium-bin/default.nix
+++ b/pkgs/applications/networking/browsers/chromium-bin/default.nix
@@ -34,16 +34,9 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
-    appDir="$out/Applications/${appName}.app"
-    binDir="$appDir"/Contents/MacOS
-
-    mkdir -p $out/bin
-    # expects a .app folder in the source folder
-    mkdir $out/Applications
-    cp -r ${appName}.app/ $appDir
-
-    # Make application available in bin/
-    makeWrapper $binDir/${appName} $out/bin/${pname}
+    mkdir -p "$out/bin" "$out/Applications"
+    mv -t "$out/Applications/" "${appName}.app/"
+    makeWrapper "$out/Applications/${appName}.app/Contents/MacOS/${appName}" "$out/bin/${pname}"
   '';
 
   meta = {

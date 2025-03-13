From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] trenchbroom: fix build
Date: Thu, 13 Mar 2025 03:20:23 +0000
Message-ID: <389421.patch.83556516a65c@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/83556516a65c9a6d78210407b146c04b4a71d7d2
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/trenchbroom/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/trenchbroom/default.nix b/pkgs/applications/misc/trenchbroom/default.nix
index 668caa4d48a4..bc7a43919e18 100644
--- a/pkgs/applications/misc/trenchbroom/default.nix
+++ b/pkgs/applications/misc/trenchbroom/default.nix
@@ -139,18 +139,15 @@ stdenv.mkDerivation rec {
     "-DCMAKE_PREFIX_PATH=cmake/packages"
   ];
 
-  ninjaFlags = [
-    "TrenchBroom"
-  ];
+  ninjaFlags = [ "TrenchBroom" ];
 
   postInstall = ''
-    pushd $out/share/TrenchBroom/icons
+    pushd ../app/resources/linux/icons
 
     for F in icon_*.png; do
       SIZE=$(echo $F|sed -e s/icon_// -e s/.png//)
       DIR=$out/share/icons/hicolor/$SIZE"x"$SIZE/apps
-      mkdir -p $DIR
-      ln -s ../../../../TrenchBroom/icons/$F $DIR/trenchbroom.png
+      install -Dm644 $F $DIR/trenchbroom.png
     done
 
     popd

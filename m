From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trenchbroom: fix build
Date: Sun, 09 Mar 2025 10:09:41 +0000
Message-ID: <388408.patch.af2876cbc047@nixpkgs.nixlore.dev>
In-Reply-To: <388408@nixpkgs.nixlore.dev>
References: <388408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388408/commits/af2876cbc0476f0671940a65d659d08340d0cb29
X-GitHub-Login: ghost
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

From: "emaryn" <197520219+emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gopeed: fix libgopeed
Date: Wed, 12 Feb 2025 13:22:15 +0000
Message-ID: <381451.patch.7d4b637fa6fe@nixpkgs.nixlore.dev>
In-Reply-To: <381451@nixpkgs.nixlore.dev>
References: <381451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381451/commits/7d4b637fa6fe2d2dd1ddf421046a6bcad689738d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopeed/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/gopeed/package.nix b/pkgs/by-name/go/gopeed/package.nix
index 7506d33e295f..94637211283a 100644
--- a/pkgs/by-name/go/gopeed/package.nix
+++ b/pkgs/by-name/go/gopeed/package.nix
@@ -34,8 +34,9 @@ let
     buildPhase = ''
       runHook preBuild
 
-      mkdir -p $out/lib
+      mkdir -p $out/lib $out/bin
       go build -tags nosqlite -ldflags="-w -s -X github.com/GopeedLab/gopeed/pkg/base.Version=v${version}" -buildmode=c-shared -o $out/lib/libgopeed.so github.com/GopeedLab/gopeed/bind/desktop
+      go build -ldflags="-w -s" -o $out/bin/host github.com/GopeedLab/gopeed/cmd/host
 
       runHook postBuild
     '';
@@ -60,6 +61,7 @@ flutter324.buildFlutterApplication {
   preBuild = ''
     mkdir -p linux/bundle/lib
     cp ${libgopeed}/lib/libgopeed.so linux/bundle/lib/libgopeed.so
+    cp ${libgopeed}/bin/host assets/host/host
   '';
 
   postInstall = ''
@@ -68,6 +70,11 @@ flutter324.buildFlutterApplication {
     install -Dm644 assets/icon/icon_1024.png $out/share/icons/hicolor/1024x1024/apps/com.gopeed.Gopeed.png
   '';
 
+  preFixup = ''
+    patchelf --add-needed libgopeed.so \
+      --add-rpath $out/app/gopeed/lib $out/app/gopeed/gopeed
+  '';
+
   passthru.updateScript = ./update.sh;
 
   meta = metaCommon // {

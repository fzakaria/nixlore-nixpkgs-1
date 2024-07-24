From: "Christoph Traut" <36698777+dragano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appimage-run: Expose $APPIMAGE
Date: Wed, 24 Jul 2024 13:30:27 +0000
Message-ID: <329652.patch.20a037237cc4@nixpkgs.nixlore.dev>
In-Reply-To: <329652@nixpkgs.nixlore.dev>
References: <329652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329652/commits/20a037237cc4ba866a35d575115337c7611a67b0
X-GitHub-Login: dragano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is supposed to be visible by the AppImage: https://docs.appimage.org/packaging-guide/environment-variables.html
---
 pkgs/build-support/appimage/appimage-exec.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/appimage/appimage-exec.sh b/pkgs/build-support/appimage/appimage-exec.sh
index b91d13c4a235..975dfb4c3d93 100755
--- a/pkgs/build-support/appimage/appimage-exec.sh
+++ b/pkgs/build-support/appimage/appimage-exec.sh
@@ -10,6 +10,7 @@ apprun_opt=true
 OWD=$(readlink -f .)
 # can be read by appimages: https://docs.appimage.org/packaging-guide/environment-variables.html
 export OWD
+export APPIMAGE
 
 # src : AppImage
 # dest : let's unpack() create the directory

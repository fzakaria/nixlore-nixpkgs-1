From: "Erik" <erikvillarreal7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] update to v10
Date: Wed, 06 Mar 2024 22:42:21 +0000
Message-ID: <293885.patch.27ad8ca5effd@nixpkgs.nixlore.dev>
In-Reply-To: <293885@nixpkgs.nixlore.dev>
References: <293885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293885/commits/27ad8ca5effdd0c799174e5a33ab3b36eeca8f2d
X-GitHub-Login: LynxEko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nosqlbooster4mongo/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/no/nosqlbooster4mongo/package.nix b/pkgs/by-name/no/nosqlbooster4mongo/package.nix
index 6df79c00f4ce..9e7a7fb7da44 100644
--- a/pkgs/by-name/no/nosqlbooster4mongo/package.nix
+++ b/pkgs/by-name/no/nosqlbooster4mongo/package.nix
@@ -8,9 +8,10 @@
 }:
 let
   pname = "nosqlbooster4mongo";
-  version = "8.1.7";
+  major_version = "10"
+  version = "${major_version}.0.3";
   src = fetchurl {
-    url = "https://s3.nosqlbooster.com/download/releasesv8/nosqlbooster4mongo-${version}.AppImage";
+    url = "https://s3.nosqlbooster.com/download/releasesv${major_version}/nosqlbooster4mongo-${version}.AppImage";
     hash = "sha256-+LJS3lqRPAIcCbGniLcxoL1yfRhlmn7S1OrWuedHufU=";
   };
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
@@ -31,7 +32,6 @@ in appimageTools.wrapType2 {
     };
   in ''
     mkdir -p $out/share/applications $out/share/pixmaps
-    mv $out/bin/${pname}-${version} $out/bin/${pname}
 
     # Install XDG Desktop file and its icon
     install -Dm444 ${appimageContents}/${pname}.desktop -t $out/share/applications
@@ -45,7 +45,7 @@ in appimageTools.wrapType2 {
   meta = {
     description = "Shell-centric GUI tool for MongoDB";
     homepage = "https://nosqlbooster.com/home";
-    changelog = "https://nosqlbooster.com/blog/announcing-nosqlbooster-81/";
+    changelog = "https://nosqlbooster.com/blog/announcing-nosqlbooster-${major_version}/";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [ lynxeko ];
     platforms = [ "x86_64-linux" ];

From: "Luna Spirito" <guardspirit@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jan: 0.5.17 -> 0.6.4
Date: Thu, 10 Jul 2025 18:08:45 +0000
Message-ID: <424117.patch.fcbc8990a47f@nixpkgs.nixlore.dev>
In-Reply-To: <424117@nixpkgs.nixlore.dev>
References: <424117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424117/commits/fcbc8990a47f28f7d15d12132b368ddaf158e114
X-GitHub-Login: luna-spirito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jan/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ja/jan/package.nix b/pkgs/by-name/ja/jan/package.nix
index 65d8ac7463e5..de5603a9e0b8 100644
--- a/pkgs/by-name/ja/jan/package.nix
+++ b/pkgs/by-name/ja/jan/package.nix
@@ -5,11 +5,11 @@
 }:
 
 let
-  pname = "jan";
-  version = "0.5.17";
+  pname = "Jan";
+  version = "0.6.4";
   src = fetchurl {
-    url = "https://github.com/janhq/jan/releases/download/v${version}/jan-linux-x86_64-${version}.AppImage";
-    hash = "sha256-Gvjkq4GWC7aYDrlTF7496C5IlcT+vzU+soumrVwux/I=";
+    url = "https://github.com/janhq/jan/releases/download/v${version}/Jan_${version}_amd64.AppImage";
+    hash = "sha256-bMsJtu43UGJQ/ZyFsqTofym3BhT/mjvcnAV13WTXDSI=";
   };
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
@@ -18,9 +18,7 @@ appimageTools.wrapType2 {
   inherit pname version src;
 
   extraInstallCommands = ''
-    install -Dm444 ${appimageContents}/jan.desktop -t $out/share/applications
-    substituteInPlace $out/share/applications/jan.desktop \
-      --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=jan'
+    install -Dm444 ${appimageContents}/Jan.desktop -t $out/share/applications
     cp -r ${appimageContents}/usr/share/icons $out/share
   '';
 

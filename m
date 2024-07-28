From: =?utf-8?q?C=C3=A9sar_Gonz=C3=A1lez_Gir=C3=B3n?= <58153130+Gambled23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rquickshare: 0.8.2 -> 0.10.2
Date: Sun, 28 Jul 2024 01:07:47 +0000
Message-ID: <330551.patch.c9f3e91a2ea1@nixpkgs.nixlore.dev>
In-Reply-To: <330551@nixpkgs.nixlore.dev>
References: <330551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330551/commits/c9f3e91a2ea11d4da84a63693300fe0ba680855d
X-GitHub-Login: Gambled23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rq/rquickshare/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/rq/rquickshare/package.nix b/pkgs/by-name/rq/rquickshare/package.nix
index 6f47876dc2e4..b738690c65c9 100644
--- a/pkgs/by-name/rq/rquickshare/package.nix
+++ b/pkgs/by-name/rq/rquickshare/package.nix
@@ -5,19 +5,19 @@
 }:
 let
   pname = "rquickshare";
-  version = "0.8.2";
+  version = "0.10.2";
   src = fetchurl {
-    url = "https://github.com/Martichou/rquickshare/releases/download/v${version}/r-quick-share_${version}_amd64.AppImage";
-    hash = "sha256-0r8G3f46nHfTeReai4mWCykyx65AoaoGc0L7nrGEhTQ=";
+    url = "https://github.com/Martichou/rquickshare/releases/download/v${version}/r-quick-share-main_v${version}_glibc-2.39_amd64.AppImage";
+    hash = "sha256-VbHz9bSob3XSt7ut3jAiSl1/AV+Jw+SOP1mWBI5ggYQ=";
   };
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
 in
 appimageTools.wrapType2 {
   inherit pname version src;
   extraInstallCommands = ''
-    install -Dm444 ${appimageContents}/r-quick-share.desktop -t $out/share/applications
-    substituteInPlace $out/share/applications/r-quick-share.desktop \
-      --replace-fail 'Exec=r-quick-share' 'Exec=rquickshare %u'
+    install -Dm444 ${appimageContents}/rquickshare.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/rquickshare.desktop \
+      --replace-fail 'Exec=rquickshare' 'Exec=rquickshare %u'
     cp -r ${appimageContents}/usr/share/icons $out/share
   '';
 

From: "Geoffry Song" <goffrie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dropbox: add libGL to the FHS environment
Date: Tue, 15 Oct 2024 07:19:43 +0000
Message-ID: <348711.patch.74cf736a463e@nixpkgs.nixlore.dev>
In-Reply-To: <348711@nixpkgs.nixlore.dev>
References: <348711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348711/commits/74cf736a463e529c59f1f913c639ab20c95e68c5
X-GitHub-Login: goffrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dropbox v209 has stopped shipping libGL.so, which causes a crash on startup if it's missing and $DISPLAY is set.
---
 pkgs/applications/networking/dropbox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index fd48bc86a9b8..c0e9cc5a3240 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -39,7 +39,7 @@ buildFHSEnv {
 
   targetPkgs = pkgs: with pkgs; with xorg; [
     libICE libSM libX11 libXcomposite libXdamage libXext libXfixes libXrender
-    libXxf86vm libxcb xkeyboardconfig
+    libXxf86vm libGL libxcb xkeyboardconfig
     curl dbus firefox-bin fontconfig freetype gcc glib gnutar libxml2 libxslt
     procps zlib mesa libxshmfence libpthreadstubs libappindicator
   ];

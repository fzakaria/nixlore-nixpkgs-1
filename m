From: "Nydragon" <contact@ccnlc.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lollypop: add kid3 to build inputs.
Date: Sun, 05 May 2024 16:38:05 +0000
Message-ID: <309308.patch.93ecf9499319@nixpkgs.nixlore.dev>
In-Reply-To: <309308@nixpkgs.nixlore.dev>
References: <309308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309308/commits/93ecf9499319389c332bb7c810cdb086ec6d4ac3
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lollypop allows for metadata editing through kid3, which was missing from its derivation.
---
 pkgs/applications/audio/lollypop/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/lollypop/default.nix b/pkgs/applications/audio/lollypop/default.nix
index fb495a997154..652c4ca2515e 100644
--- a/pkgs/applications/audio/lollypop/default.nix
+++ b/pkgs/applications/audio/lollypop/default.nix
@@ -21,6 +21,7 @@
 , wrapGAppsHook
 , lastFMSupport ? true
 , youtubeSupport ? true
+, kid3Support ? true
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -69,7 +70,8 @@ python3.pkgs.buildPythonApplication rec {
   propagatedBuildInputs = with python3.pkgs;
     [ beautifulsoup4 pillow pycairo pygobject3 ]
     ++ lib.optional lastFMSupport pylast
-    ++ lib.optional youtubeSupport youtube-dl;
+    ++ lib.optional youtubeSupport youtube-dl
+    ++ lib.optional kid3Support pkgs.kid3;
 
   postPatch = ''
     chmod +x meson_post_install.py

From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] finamp: remove useless xdg-user-dirs
Date: Sun, 08 Dec 2024 11:18:44 +0000
Message-ID: <363174.patch.7789a66309fc@nixpkgs.nixlore.dev>
In-Reply-To: <363174@nixpkgs.nixlore.dev>
References: <363174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363174/commits/7789a66309fce4d92c6af1f730f7c3fa4e972f22
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/finamp/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/fi/finamp/package.nix b/pkgs/by-name/fi/finamp/package.nix
index e3a58bc3c36f..80567e7e2f86 100644
--- a/pkgs/by-name/fi/finamp/package.nix
+++ b/pkgs/by-name/fi/finamp/package.nix
@@ -1,7 +1,6 @@
 { lib
 , flutter327
 , mpv-unwrapped
-, xdg-user-dirs
 , patchelf
 , fetchFromGitHub
 , copyDesktopItems
@@ -40,10 +39,6 @@ flutter327.buildFlutterApplication {
     install -Dm644 $src/assets/icon/icon_foreground.svg $out/share/icons/hicolor/scalable/apps/finamp.svg
   '';
 
-  extraWrapProgramArgs = ''
-    --prefix PATH : ${lib.makeBinPath [ xdg-user-dirs ]}
-  '';
-
   desktopItems = [(makeDesktopItem {
     name = "Finamp";
     desktopName = "Finamp";

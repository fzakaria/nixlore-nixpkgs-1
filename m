From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] flclash: remove useless zenity
Date: Sun, 08 Dec 2024 23:48:02 +0000
Message-ID: <363407.patch.f746723f331b@nixpkgs.nixlore.dev>
In-Reply-To: <363407@nixpkgs.nixlore.dev>
References: <363407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363407/commits/f746723f331bcab6dae51ac1b2fa7af582e233b2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flclash/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/fl/flclash/package.nix b/pkgs/by-name/fl/flclash/package.nix
index 861237e7d515..6b1bbedcbab5 100644
--- a/pkgs/by-name/fl/flclash/package.nix
+++ b/pkgs/by-name/fl/flclash/package.nix
@@ -7,7 +7,6 @@
   buildGoModule,
   makeDesktopItem,
   copyDesktopItems,
-  zenity,
   wrapGAppsHook3,
   autoPatchelfHook,
 }:
@@ -97,10 +96,6 @@ flutter324.buildFlutterApplication {
     install -Dm644 ./assets/images/icon.png $out/share/pixmaps/flclash.png
   '';
 
-  extraWrapProgramArgs = ''
-    --prefix PATH : ${lib.makeBinPath [ zenity ]}
-  '';
-
   meta = {
     description = "Multi-platform proxy client based on ClashMeta, simple and easy to use, open-source and ad-free";
     homepage = "https://github.com/chen08209/FlClash";

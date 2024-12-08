From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] ente-auth: remove useless xdg-user-dirs
Date: Sun, 08 Dec 2024 11:18:43 +0000
Message-ID: <363174.patch.4b01903967ca@nixpkgs.nixlore.dev>
In-Reply-To: <363174@nixpkgs.nixlore.dev>
References: <363174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363174/commits/4b01903967ca7371b06af27ce2f0444f10d5b28c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/ente-auth/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
index f0c21d7aad87..e80e47f5611d 100644
--- a/pkgs/by-name/en/ente-auth/package.nix
+++ b/pkgs/by-name/en/ente-auth/package.nix
@@ -9,7 +9,6 @@
   copyDesktopItems,
   imagemagick,
   makeWrapper,
-  xdg-user-dirs,
 }:
 let
   # fetch simple-icons directly to avoid cloning with submodules,
@@ -89,9 +88,6 @@ flutter324.buildFlutterApplication rec {
     done
 
     install -Dm444 linux/packaging/ente_auth.appdata.xml -t $out/share/metainfo
-
-    wrapProgram $out/bin/ente_auth \
-      --prefix PATH : ${lib.makeBinPath [ xdg-user-dirs ]}
   '';
 
   passthru.updateScript = ./update.sh;

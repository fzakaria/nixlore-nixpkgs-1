From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] oneanime: remove useless xdg-user-dirs
Date: Sun, 08 Dec 2024 11:18:47 +0000
Message-ID: <363174.patch.97fcdafc591e@nixpkgs.nixlore.dev>
In-Reply-To: <363174@nixpkgs.nixlore.dev>
References: <363174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363174/commits/97fcdafc591e5b91c1cf61cba4cf7291fafb92c6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/oneanime/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/on/oneanime/package.nix b/pkgs/by-name/on/oneanime/package.nix
index 9e116aab3d74..5abde1124c9e 100644
--- a/pkgs/by-name/on/oneanime/package.nix
+++ b/pkgs/by-name/on/oneanime/package.nix
@@ -12,7 +12,6 @@
   libpulseaudio,
   libdrm,
   mesa,
-  xdg-user-dirs,
   libva,
   libva1,
   libvdpau,
@@ -104,10 +103,6 @@ flutter324.buildFlutterApplication rec {
     ln -s ${lib.getLib libvdpau}/lib/libvdpau.so.1  $out/app/${pname}/lib/libvdpau.so.1
   '';
 
-  extraWrapProgramArgs = ''
-    --prefix PATH : ${lib.makeBinPath [ xdg-user-dirs ]}
-  '';
-
   meta = {
     description = "Anime1 third-party client with bullet screen";
     homepage = "https://github.com/Predidit/oneAnime";

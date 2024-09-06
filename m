From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] osu-lazer-bin: disable auto updates
Date: Fri, 06 Sep 2024 15:20:07 +0000
Message-ID: <340125.patch.9957d3ae6481@nixpkgs.nixlore.dev>
In-Reply-To: <340125@nixpkgs.nixlore.dev>
References: <340125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340125/commits/9957d3ae64815626bcc37386c02c4afb6e13ca19
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/osu-lazer/bin.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/games/osu-lazer/bin.nix b/pkgs/games/osu-lazer/bin.nix
index 9ea06767b378..e7c1de1dfbb3 100644
--- a/pkgs/games/osu-lazer/bin.nix
+++ b/pkgs/games/osu-lazer/bin.nix
@@ -3,6 +3,7 @@
 , fetchurl
 , fetchzip
 , appimageTools
+, makeWrapper
 }:
 
 let
@@ -64,7 +65,10 @@ else appimageTools.wrapType2 {
       contents = appimageTools.extract { inherit pname version src; };
     in
     ''
+      . ${makeWrapper}/nix-support/setup-hook
       mv -v $out/bin/${pname} $out/bin/osu\!
+      wrapProgram $out/bin/osu\! \
+        --set OSU_EXTERNAL_UPDATE_PROVIDER 1
       install -m 444 -D ${contents}/osu\!.desktop -t $out/share/applications
       for i in 16 32 48 64 96 128 256 512 1024; do
         install -D ${contents}/osu\!.png $out/share/icons/hicolor/''${i}x$i/apps/osu\!.png

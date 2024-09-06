From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] osu-lazer-bin: don't escape exclamation marks
Date: Fri, 06 Sep 2024 15:20:09 +0000
Message-ID: <340125.patch.51dc189cf999@nixpkgs.nixlore.dev>
In-Reply-To: <340125@nixpkgs.nixlore.dev>
References: <340125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340125/commits/51dc189cf999aec090f720ec2e90b8156d9969a8
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/osu-lazer/bin.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/osu-lazer/bin.nix b/pkgs/games/osu-lazer/bin.nix
index e7c1de1dfbb3..d3dd268620ed 100644
--- a/pkgs/games/osu-lazer/bin.nix
+++ b/pkgs/games/osu-lazer/bin.nix
@@ -66,12 +66,12 @@ else appimageTools.wrapType2 {
     in
     ''
       . ${makeWrapper}/nix-support/setup-hook
-      mv -v $out/bin/${pname} $out/bin/osu\!
-      wrapProgram $out/bin/osu\! \
+      mv -v $out/bin/${pname} $out/bin/osu!
+      wrapProgram $out/bin/osu! \
         --set OSU_EXTERNAL_UPDATE_PROVIDER 1
-      install -m 444 -D ${contents}/osu\!.desktop -t $out/share/applications
+      install -m 444 -D ${contents}/osu!.desktop -t $out/share/applications
       for i in 16 32 48 64 96 128 256 512 1024; do
-        install -D ${contents}/osu\!.png $out/share/icons/hicolor/''${i}x$i/apps/osu\!.png
+        install -D ${contents}/osu!.png $out/share/icons/hicolor/''${i}x$i/apps/osu!.png
       done
     '';
 }

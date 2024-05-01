From: "sodiboo" <git@sodi.boo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] simutrans: add scalable icon and .desktop entry
Date: Wed, 01 May 2024 23:52:12 +0000
Message-ID: <308395.patch.e590c620437f@nixpkgs.nixlore.dev>
In-Reply-To: <308395@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395/commits/e590c620437f2d7d117fdf1639ef1ff71b243206
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simutrans/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/si/simutrans/package.nix b/pkgs/by-name/si/simutrans/package.nix
index 79d6b4eafd9d..9f829fc55d8b 100644
--- a/pkgs/by-name/si/simutrans/package.nix
+++ b/pkgs/by-name/si/simutrans/package.nix
@@ -334,6 +334,11 @@ let
             --run 'export SIMUTRANS_USERDIR=''${SIMUTRANS_USERDIR-${default-home}}' \
             --run 'export SIMUTRANS_INSTALLDIR=''${SIMUTRANS_INSTALLDIR-${default-home}/paksets}' \
             --add-flags "-set_basedir $out/share/simutrans"
+
+          mkdir -p $out/share/{applications,icons/hicolor/scalable/apps}
+
+          cp ${src}/trunk/src/simutrans/simutrans.svg $out/share/icons/hicolor/scalable/apps/simutrans.svg
+          cp ${src}/trunk/src/linux/simutrans.desktop $out/share/applications/simutrans.desktop
         '';
 
       strip = false;

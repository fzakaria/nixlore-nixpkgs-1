From: "aikooo7" <prozinhopro1973@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_betterdiscord-installer:_1.0.0-beta_=E2=86=92_1.3.0?=
Date: Sun, 14 Jan 2024 02:25:02 +0000
Message-ID: <280852.patch.07535c9fda9a@nixpkgs.nixlore.dev>
In-Reply-To: <280852@nixpkgs.nixlore.dev>
References: <280852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280852/commits/07535c9fda9a0666dff8dc927db16c6256a74ad5
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/betterdiscord-installer/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/betterdiscord-installer/default.nix b/pkgs/tools/misc/betterdiscord-installer/default.nix
index f064f5227bf9..70ec9c334edd 100644
--- a/pkgs/tools/misc/betterdiscord-installer/default.nix
+++ b/pkgs/tools/misc/betterdiscord-installer/default.nix
@@ -1,23 +1,24 @@
 { appimageTools, lib, fetchurl }:
 let
   pname = "betterdiscord-installer";
-  version = "1.0.0-beta";
+  version = "1.3.0";
   name = "${pname}-${version}";
 
   src = fetchurl {
     url = "https://github.com/BetterDiscord/Installer/releases/download/v${version}/Betterdiscord-Linux.AppImage";
-    sha256 = "103acb11qmvjmf6g9lgsfm5jyahfwfdqw0x9w6lmv1hzwbs26dsr";
+    sha256 = "sha256-In5J6TWoJsFODDwMXd1lMg3341IZJD2OJebVtgISxP0=";
   };
 
   appimageContents = appimageTools.extract { inherit name src; };
-in appimageTools.wrapType2 {
+in
+appimageTools.wrapType2 {
   inherit name src;
 
   extraInstallCommands = ''
     mv $out/bin/${name} $out/bin/${pname}
 
-    install -m 444 -D ${appimageContents}/betterdiscord.desktop -t $out/share/applications
-    substituteInPlace $out/share/applications/betterdiscord.desktop \
+    install -m 444 -D ${appimageContents}/betterdiscord-installer.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/betterdiscord-installer.desktop \
       --replace 'Exec=AppRun' 'Exec=${pname}'
     cp -r ${appimageContents}/usr/share/icons $out/share
   '';
@@ -26,7 +27,7 @@ in appimageTools.wrapType2 {
     description = "Installer for BetterDiscord";
     homepage = "https://betterdiscord.app";
     license = licenses.mit;
-    maintainers = [ maintainers.ivar ];
+    maintainers = with maintainers; [ ivar aikooo7 ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "betterdiscord-installer";
   };

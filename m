From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] s
Date: Sat, 11 Jan 2025 17:30:31 +0000
Message-ID: <372991.patch.8751014e7419@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/8751014e74192244a87c02ffcfa40fe882cb2b4e
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 628845e18eff..5913c5ece7a7 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -82,11 +82,13 @@ stdenv.mkDerivation rec {
   installPhase = ''
   runHook preInstall
     mkdir -p $out/${pname}-${version}
+    mkdir -p $out/share/icons
+    mkdir -p $out/bin
     install -m755 -D launcher $out/${pname}-${version}/launcher
     install -m755 -D gaijin_selfupdater $out/${pname}-${version}/gaijin_selfupdater
     install -m755 -D bpreport $out/${pname}-${version}/bpreport
-    install -m755 -D launcher.ico $out/${pname}-${version}/launcher.ico
-    install -m755 -D ${acesx86_64} $out/${pname}-${version}/acesx86_64
+    install -m755 -D launcher.ico $out/share/icons/launcher.ico
+    install -m755 -D ${acesx86_64} $out/bin/acesx86_64
 
     cp ca-bundle.crt $out/${pname}-${version}/ca-bundle.crt
     cp launcherr.dat $out/${pname}-${version}/launcherr.dat
@@ -107,7 +109,7 @@ stdenv.mkDerivation rec {
 
 desktopItem = makeDesktopItem rec {
   name = "War Thunder";
-  exec = "War-Thunder/086d99e/acesx86_64";
+  exec = "acesx86_64";
   icon = "launcher.ico";
   desktopName = "War Thunder";
   terminal = true;

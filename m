From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgmodeler: add desktop file
Date: Sat, 19 Oct 2024 21:20:10 +0000
Message-ID: <349868.patch.80af6cbc2097@nixpkgs.nixlore.dev>
In-Reply-To: <349868@nixpkgs.nixlore.dev>
References: <349868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349868/commits/80af6cbc2097531d9a260eadde971ca5393886c1
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pgmodeler/default.nix | 21 ++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/pgmodeler/default.nix b/pkgs/applications/misc/pgmodeler/default.nix
index 35777a0b2563..08835ba6a08a 100644
--- a/pkgs/applications/misc/pgmodeler/default.nix
+++ b/pkgs/applications/misc/pgmodeler/default.nix
@@ -1,6 +1,8 @@
 { lib
 , stdenv
+, copyDesktopItems
 , fetchFromGitHub
+, makeDesktopItem
 , wrapQtAppsHook
 , pkg-config
 , qmake
@@ -22,7 +24,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-axw0/QFQfnEc2P8tFRtSY5vVUJTqv+kRn68GXdZ5SeQ=";
   };
 
-  nativeBuildInputs = [ pkg-config qmake wrapQtAppsHook ];
+  nativeBuildInputs = [ pkg-config qmake wrapQtAppsHook copyDesktopItems ];
   qmakeFlags = [ "pgmodeler.pro" "CONFIG+=release" ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "PGSQL_INC=${lib.getDev postgresql}/include"
     "PGSQL_LIB=${lib.getLib postgresql}/lib/libpq.dylib"
@@ -36,7 +38,22 @@ stdenv.mkDerivation rec {
     ++ lib.optionals stdenv.hostPlatform.isLinux [ qtwayland ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ cups libxml2 ];
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+  desktopItems = [
+    (makeDesktopItem {
+      name = "pgModeler";
+      exec = "pgmodeler";
+      icon = "pgmodeler";
+      desktopName = "PgModeler";
+      genericName = "PgModeler";
+      comment = meta.description;
+      categories = [ "Development" ];
+      startupWMClass = "pgmodeler";
+    })
+  ];
+
+  postInstall = ''
+    install -Dm444 apps/pgmodeler/res/windows_ico.ico $out/share/icons/hicolor/256x256/apps/pgmodeler.ico
+  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir -p $out/bin
     for item in pgmodeler pgmodeler-{cli,se,ch}
     do

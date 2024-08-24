From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/22] pantheon.switchboard-plug-about: 6.2.0 -> 8.0.0
Date: Sat, 24 Aug 2024 03:55:23 +0000
Message-ID: <336934.patch.18a15c1671b1@nixpkgs.nixlore.dev>
In-Reply-To: <336934@nixpkgs.nixlore.dev>
References: <336934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336934/commits/18a15c1671b1a8c971ccf4de171e66de21cb4b34
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/switchboard-plug-about/compare/6.2.0...8.0.0
---
 .../apps/switchboard-plugs/about/default.nix  | 37 +++++++------------
 1 file changed, 14 insertions(+), 23 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/about/default.nix b/pkgs/desktops/pantheon/apps/switchboard-plugs/about/default.nix
index 5aff02f08170..51fbfb7cc370 100644
--- a/pkgs/desktops/pantheon/apps/switchboard-plugs/about/default.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard-plugs/about/default.nix
@@ -1,44 +1,37 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, fetchpatch
 , nix-update-script
 , meson
 , ninja
 , pkg-config
 , vala
+, libadwaita
 , libgee
 , libgtop
 , libgudev
-, libhandy
-, granite
-, gtk3
+, granite7
+, gtk4
+, packagekit
+, polkit
 , switchboard
 , udisks2
 , fwupd
 , appstream
+, elementary-settings-daemon
 }:
 
 stdenv.mkDerivation rec {
   pname = "switchboard-plug-about";
-  version = "6.2.0";
+  version = "8.0.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = pname;
     rev = version;
-    sha256 = "sha256-MJybc2yAchU6qMqkoRz45QdhR7bj/UFk2nyxcBivsHI=";
+    sha256 = "sha256-6b6nuOp4pEufHEmTraSfKpbtPuO3Z9hQJfvKuuyy7as=";
   };
 
-  patches = [
-    # Add support for AppStream 1.0
-    # https://github.com/elementary/switchboard-plug-about/pull/275
-    (fetchpatch {
-      url = "https://github.com/elementary/switchboard-plug-about/commit/72d7da13da2824812908276751fd3024db2dd0f8.patch";
-      hash = "sha256-R7oW3mL77/JNqxuMiqxtdMlHWMJgGRQBBzVeRiqx8PY=";
-    })
-  ];
-
   nativeBuildInputs = [
     meson
     ninja
@@ -48,22 +41,20 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     appstream
+    elementary-settings-daemon # for gsettings schemas
     fwupd
-    granite
-    gtk3
+    granite7
+    gtk4
+    libadwaita
     libgee
     libgtop
     libgudev
-    libhandy
+    packagekit
+    polkit
     switchboard
     udisks2
   ];
 
-  mesonFlags = [
-    # Does not play nice with the nix-snowflake logo
-    "-Dwallpaper=false"
-  ];
-
   passthru = {
     updateScript = nix-update-script { };
   };

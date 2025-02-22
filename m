From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pantheon-tweaks: 2.1.0 -> 2.2.0
Date: Sat, 22 Feb 2025 09:12:31 +0000
Message-ID: <384180.patch.d2cebc78a94e@nixpkgs.nixlore.dev>
In-Reply-To: <384180@nixpkgs.nixlore.dev>
References: <384180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384180/commits/d2cebc78a94eb74a3937ef5d8e67aec5a47a4e09
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pantheon-tweaks/pantheon-tweaks/compare/2.1.0...2.2.0
---
 pkgs/by-name/pa/pantheon-tweaks/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pa/pantheon-tweaks/package.nix b/pkgs/by-name/pa/pantheon-tweaks/package.nix
index 2d76fdd0b3c4..a25da6a1f4af 100644
--- a/pkgs/by-name/pa/pantheon-tweaks/package.nix
+++ b/pkgs/by-name/pa/pantheon-tweaks/package.nix
@@ -9,6 +9,7 @@
   sassc,
   vala,
   wrapGAppsHook4,
+  gnome-settings-daemon,
   gtk4,
   libgee,
   pango,
@@ -17,13 +18,13 @@
 
 stdenv.mkDerivation rec {
   pname = "pantheon-tweaks";
-  version = "2.1.0";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "pantheon-tweaks";
     repo = pname;
     rev = version;
-    hash = "sha256-NrDBr7Wtfxf9UA/sbi9ilgrlxK6QGQAopuz3TV2ITjs=";
+    hash = "sha256-5RsNVUQ8FJmtdI7Z2le+qt9b13zHlQxiyTaUY15wSkw=";
   };
 
   nativeBuildInputs = [
@@ -37,21 +38,21 @@ stdenv.mkDerivation rec {
 
   buildInputs =
     [
+      gnome-settings-daemon # org.gnome.settings-daemon.plugins.xsettings
       gtk4
       libgee
       pango
     ]
     ++ (with pantheon; [
-      elementary-files # settings schemas
-      elementary-terminal # settings schemas
+      elementary-files # io.elementary.files.preferences
+      elementary-terminal # io.elementary.terminal.settings
       granite7
       switchboard
     ]);
 
-  postPatch = ''
-    substituteInPlace src/Settings/ThemeSettings.vala \
-      --replace-fail "/usr/share/" "/run/current-system/sw/share/"
-  '';
+  mesonFlags = [
+    "-Dsystheme_rootdir=/run/current-system/sw/share"
+  ];
 
   passthru = {
     updateScript = nix-update-script { };

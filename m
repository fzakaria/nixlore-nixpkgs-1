From: "Popa Ioan Alexandru" <alexioanpopa11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] themechanger: 0.12.0 -> 0.12.1 https://github.com/ALEX11BR/ThemeChanger/releases/tag/v0.12.1
Date: Wed, 19 Feb 2025 06:07:23 +0000
Message-ID: <383257.patch.03aaa52a3050@nixpkgs.nixlore.dev>
In-Reply-To: <383257@nixpkgs.nixlore.dev>
References: <383257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383257/commits/03aaa52a3050eb26583614a3c50899193eb1ce5b
X-GitHub-Login: ALEX11BR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add as buildInputs the packages that provide the GSettings schemas used by ThemeChanger
---
 pkgs/by-name/th/themechanger/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/themechanger/package.nix b/pkgs/by-name/th/themechanger/package.nix
index c62d5a5875ff..8d1f483c3f82 100644
--- a/pkgs/by-name/th/themechanger/package.nix
+++ b/pkgs/by-name/th/themechanger/package.nix
@@ -5,9 +5,12 @@
   ninja,
   pkg-config,
   wrapGAppsHook3,
+  cinnamon-gsettings-overrides,
   desktop-file-utils,
   glib,
+  gnome,
   gtk3,
+  mate,
   python3,
   gsettings-desktop-schemas,
   python3Packages,
@@ -16,14 +19,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "themechanger";
-  version = "0.12.0";
+  version = "0.12.1";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "ALEX11BR";
     repo = "ThemeChanger";
     rev = "v${version}";
-    hash = "sha256-/quCi2srn9XlhJQKYNkOaZDHTwdciB9SAlF/RML0q+M=";
+    hash = "sha256-+uTofigS1F/nBNs/OyJ+RSz10DNnqgvNjWpkTXAvARM=";
   };
 
   nativeBuildInputs = [
@@ -37,8 +40,12 @@ python3Packages.buildPythonApplication rec {
   ];
 
   buildInputs = [
+    cinnamon-gsettings-overrides
     glib
+    gnome.nixos-gsettings-overrides
     gtk3
+    mate.mate-desktop
+    mate.mate-settings-daemon
     python3
     gsettings-desktop-schemas
   ];

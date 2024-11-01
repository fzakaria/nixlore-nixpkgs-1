From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus-map: drop
Date: Fri, 01 Nov 2024 22:27:29 +0000
Message-ID: <353007.patch.7ab046eba505@nixpkgs.nixlore.dev>
In-Reply-To: <353007@nixpkgs.nixlore.dev>
References: <353007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353007/commits/7ab046eba505e862970cc84efae54f8a5806f873
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is incompatible with procps 4 (libproc2) and has been unmaintained
for a while.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/tools/misc/dbus-map/default.nix | 28 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 pkgs/top-level/all-packages.nix      |  2 --
 3 files changed, 1 insertion(+), 30 deletions(-)
 delete mode 100644 pkgs/tools/misc/dbus-map/default.nix

diff --git a/pkgs/tools/misc/dbus-map/default.nix b/pkgs/tools/misc/dbus-map/default.nix
deleted file mode 100644
index de5c07041fdb..000000000000
--- a/pkgs/tools/misc/dbus-map/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ stdenv, lib, fetchFromGitHub, pkg-config, glib, procps, libxml2 }:
-
-stdenv.mkDerivation {
-  pname = "dbus-map";
-  version = "2015-05-28";
-  src = fetchFromGitHub {
-    owner = "taviso";
-    repo = "dbusmap";
-    rev = "43703fc5e15743309b67131b5ba457b0d6ea7667";
-    sha256 = "1pjqn6w29ci8hfxkn1aynzfc8nvy3pqv3hixbxwr7qx20g4rwvdc";
-  };
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    glib procps libxml2
-  ];
-  installPhase = ''
-    mkdir -p $out/bin
-    mv dbus-map $out/bin
-  '';
-  meta = with lib; {
-    description = "Simple utility for enumerating D-Bus endpoints, an nmap for D-Bus";
-    homepage = "https://github.com/taviso/dbusmap";
-    license = licenses.gpl2Only;
-    platforms = platforms.linux;
-    maintainers = [ ];
-    mainProgram = "dbus-map";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 394335eaee14..80e1f0dd59b7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -262,6 +262,7 @@ mapAliases {
   dart-sass-embedded = throw "dart-sass-embedded has been removed from nixpkgs, as is now included in Dart Sass itself.";
   dat = nodePackages.dat;
   dbeaver = throw "'dbeaver' has been renamed to/replaced by 'dbeaver-bin'"; # Added 2024-05-16
+  dbus-map = throw "'dbus-map' has been dropped as it is unmaintained"; # Added 2024-11-01
   deadpixi-sam = deadpixi-sam-unstable;
 
   debugedit-unstable = throw "'debugedit-unstable' has been renamed to/replaced by 'debugedit'"; # Converted to throw 2024-10-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 880cc0742ac2..d88411396c08 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36846,8 +36846,6 @@ with pkgs;
 
   dbacl = callPackage ../tools/misc/dbacl { };
 
-  dbus-map = callPackage ../tools/misc/dbus-map { };
-
   dell-530cdn = callPackage ../misc/drivers/dell-530cdn { };
 
   dockutil = callPackage ../os-specific/darwin/dockutil { };

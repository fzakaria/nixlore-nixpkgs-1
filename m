From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] l3afpad: remove
Date: Sat, 14 Sep 2024 13:47:46 +0000
Message-ID: <341837.patch.19808ce7f0bc@nixpkgs.nixlore.dev>
In-Reply-To: <341837@nixpkgs.nixlore.dev>
References: <341837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341837/commits/19808ce7f0bc4cc694d3ef99c9edd7ae7388aa74
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/l3afpad/default.nix | 26 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 1 insertion(+), 28 deletions(-)
 delete mode 100644 pkgs/applications/editors/l3afpad/default.nix

diff --git a/pkgs/applications/editors/l3afpad/default.nix b/pkgs/applications/editors/l3afpad/default.nix
deleted file mode 100644
index bcf20e4af55d..000000000000
--- a/pkgs/applications/editors/l3afpad/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, stdenv, intltool, pkg-config, gtk3, fetchFromGitHub
-, autoreconfHook, wrapGAppsHook3 }:
-
-stdenv.mkDerivation rec {
-  version = "unstable-2022-02-14";
-  pname = "l3afpad";
-
-  src = fetchFromGitHub {
-    owner = "stevenhoneyman";
-    repo = pname;
-    rev = "16f22222116b78b7f6a6fd83289937cdaabed624";
-    sha256 = "sha256-ly2w9jmRlprm/PnyC0LYjrxBVK+J0DLiSpzuTUMZpWA=";
-  };
-
-  nativeBuildInputs = [ pkg-config autoreconfHook wrapGAppsHook3 intltool ];
-  buildInputs = [ gtk3 ];
-
-  meta = with lib; {
-    description = "Simple text editor forked from Leafpad using GTK+ 3.x";
-    homepage = "https://github.com/stevenhoneyman/l3afpad";
-    platforms = platforms.linux;
-    maintainers = [ ];
-    license = licenses.gpl2;
-    mainProgram = "l3afpad";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 57da02c21e62..d206e71f3170 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -769,6 +769,7 @@ mapAliases ({
 
   ### L ###
 
+  l3afpad = throw "'l3afpad' has been removed due to lack of maintenance upstream. Consider using 'xfce.mousepad' instead"; # Added 2024-09-14
   larynx = piper-tts; # Added 2023-05-09
   LASzip = laszip; # Added 2024-06-12
   LASzip2 = laszip_2; # Added 2024-06-12
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 897b92d3b779..7fa21dc916ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9792,8 +9792,6 @@ with pkgs;
 
   leafpad = callPackage ../applications/editors/leafpad { };
 
-  l3afpad = callPackage ../applications/editors/l3afpad { };
-
   leanblueprint = with python3Packages; toPythonApplication leanblueprint;
 
   leanify = callPackage ../tools/misc/leanify { };

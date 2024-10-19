From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] qxw: remove
Date: Sat, 19 Oct 2024 11:21:30 +0000
Message-ID: <349744.patch.f82db33d804f@nixpkgs.nixlore.dev>
In-Reply-To: <349744@nixpkgs.nixlore.dev>
References: <349744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349744/commits/f82db33d804f5dd87d374cf87bd135baa3757a3a
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/qxw/default.nix | 32 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 pkgs/top-level/all-packages.nix           |  2 --
 3 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 pkgs/applications/editors/qxw/default.nix

diff --git a/pkgs/applications/editors/qxw/default.nix b/pkgs/applications/editors/qxw/default.nix
deleted file mode 100644
index 53cdbcfc2707..000000000000
--- a/pkgs/applications/editors/qxw/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, stdenv, fetchurl, pkg-config, gtk2, pcre }:
-
-stdenv.mkDerivation rec {
-  pname = "qxw";
-  version = "20200708";
-
-  src = fetchurl {
-    url = "https://www.quinapalus.com/qxw-${version}.tar.gz";
-    sha256 = "1si3ila7137c7x4mp3jv1q1mh3jp0p4khir1yz1rwy0mp3znwv7d";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ gtk2 pcre ];
-
-  makeFlags = [ "DESTDIR=$(out)" ];
-
-  patchPhase = ''
-    sed -i 's/ `dpkg-buildflags[^`]*`//g;
-            /mkdir -p/d;
-            s/cp -a/install -D/;
-            s,/usr/games,/bin,' Makefile
-  '';
-
-  meta = with lib; {
-    description = "Program to help create and publish crosswords";
-    homepage = "https://www.quinapalus.com/qxw.html";
-    license = licenses.gpl2;
-    maintainers = [ maintainers.tckmn ];
-    platforms = platforms.linux;
-    mainProgram = "qxw";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d46f3ab7ec34..a01d0d55719e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -984,6 +984,7 @@ mapAliases {
   quicklispPackagesFor = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
   quicklispPackagesGCL = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
   quicklispPackagesSBCL = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
+  qxw = throw "'qxw' has been removed due to lack of maintenance upstream. Consider using 'crosswords' instead"; # Added 2024-10-19
 
   ### R ###
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6ef2cb0a9710..0934286e692b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32057,8 +32057,6 @@ with pkgs;
     inherit (__splicedPackages.libsForQt5) qtbase qtwebengine wrapQtAppsHook qtwayland;
   };
 
-  qxw = callPackage ../applications/editors/qxw { };
-
   rakarrack = callPackage ../applications/audio/rakarrack {
     fltk = fltk13;
   };

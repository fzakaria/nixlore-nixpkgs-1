From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] calligra: fix build with openexr 3
Date: Sat, 06 Jan 2024 03:20:04 +0000
Message-ID: <279061.patch.f853012c9284@nixpkgs.nixlore.dev>
In-Reply-To: <279061@nixpkgs.nixlore.dev>
References: <279061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279061/commits/f853012c9284859b3e7cc8bdc594554a44a8653a
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/calligra/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/office/calligra/default.nix b/pkgs/applications/office/calligra/default.nix
index 302419fdcefc..aa661b61f83a 100644
--- a/pkgs/applications/office/calligra/default.nix
+++ b/pkgs/applications/office/calligra/default.nix
@@ -6,7 +6,7 @@
 , knotifications, knotifyconfig, kparts, ktextwidgets, kwallet, kwidgetsaddons
 , kwindowsystem, kxmlgui, sonnet, threadweaver
 , kcontacts, akonadi, akonadi-calendar, akonadi-contacts
-, eigen, git, gsl, ilmbase, kproperty, kreport, lcms2, marble, pcre, libgit2, libodfgen
+, eigen, git, gsl, kproperty, kreport, lcms2, marble, pcre, libgit2, libodfgen
 , librevenge, libvisio, libwpd, libwpg, libwps, okular, openexr, openjpeg, phonon
 , poppler, pstoedit, qca-qt5, vc, fontconfig
 # TODO: package Spnav, m2mml LibEtonyek, Libqgit2
@@ -47,6 +47,14 @@ mkDerivation rec {
       url = "https://invent.kde.org/office/calligra/-/commit/6b75bec784c9835c78993349845d8c2ef22ec3de.patch";
       sha256 = "sha256-z9/4he4x0WN2K/ZGrDAAtHF/W5X1PAtpeO6s7fgL/fA=";
     })
+
+    # Fixes build with OpenEXR 3.x
+    # Can be dropped on next release
+    (fetchpatch {
+      name = "Support-building-with-OpenEXR-3.patch";
+      url = "https://github.com/KDE/calligra/commit/eab11436712f92afc6e7b14b25d1f6df217d79d7.patch";
+      hash = "sha256-wcS3CCJcTLkHclWWPLz/TzbiV0Z70eLCDPpJRMKjNHU=";
+    })
   ];
   postPatch = ''
     substituteInPlace CMakeLists.txt \
@@ -62,15 +70,13 @@ mkDerivation rec {
     kjobwidgets kcmutils kdelibs4support kio kross knotifications knotifyconfig kparts
     ktextwidgets kwallet kwidgetsaddons kwindowsystem kxmlgui sonnet threadweaver
     kcontacts akonadi akonadi-calendar akonadi-contacts
-    eigen git gsl ilmbase kproperty kreport lcms2 marble pcre libgit2 libodfgen librevenge
+    eigen git gsl kproperty kreport lcms2 marble pcre libgit2 libodfgen librevenge
     libvisio libwpd libwpg libwps okular openexr openjpeg phonon poppler qca-qt5 vc
     fontconfig
   ];
 
   propagatedUserEnvPkgs = [ kproperty ];
 
-  env.NIX_CFLAGS_COMPILE = "-I${ilmbase.dev}/include/OpenEXR";
-
   qtWrapperArgs = [
     "--prefix PATH : ${lib.getBin pstoedit}/bin"
     "--prefix XDG_DATA_DIRS : ${breeze-icons}/share"

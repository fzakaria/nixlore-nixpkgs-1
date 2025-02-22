From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freefilesync: 14.0 -> 14.2
Date: Sat, 22 Feb 2025 15:18:46 +0000
Message-ID: <384269.patch.306968264396@nixpkgs.nixlore.dev>
In-Reply-To: <384269@nixpkgs.nixlore.dev>
References: <384269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384269/commits/306968264396edc1fa1e26e7dda329bca69c4374
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freefilesync/Makefile.patch   | 48 ++++++++++++++++
 pkgs/by-name/fr/freefilesync/package.nix      | 23 +++-----
 .../skip-missing-Animal.dat.patch             | 57 +++++++++++++++++++
 3 files changed, 112 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/by-name/fr/freefilesync/Makefile.patch
 create mode 100644 pkgs/by-name/fr/freefilesync/skip-missing-Animal.dat.patch

diff --git a/pkgs/by-name/fr/freefilesync/Makefile.patch b/pkgs/by-name/fr/freefilesync/Makefile.patch
new file mode 100644
index 000000000000..58594715e737
--- /dev/null
+++ b/pkgs/by-name/fr/freefilesync/Makefile.patch
@@ -0,0 +1,48 @@
+diff --git a/FreeFileSync/Source/Makefile b/FreeFileSync/Source/Makefile
+index 9d81055..aed0f30 100644
+--- a/FreeFileSync/Source/Makefile
++++ b/FreeFileSync/Source/Makefile
+@@ -1,5 +1,5 @@
+ CXX ?= g++
+-exeName = FreeFileSync_$(shell arch)
++exeName = FreeFileSync
+ 
+ CXXFLAGS += -std=c++23 -pipe -DWXINTL_NO_GETTEXT_MACRO -I../.. -I../../zenXml -include "zen/i18n.h" -include "zen/warn_static.h" \
+            -Wall -Wfatal-errors -Wmissing-include-dirs -Wswitch-enum -Wcast-align -Wnon-virtual-dtor -Wno-unused-function -Wshadow -Wno-maybe-uninitialized \
+@@ -17,9 +17,10 @@ LDFLAGS += `pkg-config --libs   libcurl`
+ CXXFLAGS  += `pkg-config --cflags libssh2`
+ LDFLAGS += `pkg-config --libs   libssh2`
+ 
+-CXXFLAGS  += `pkg-config --cflags gtk+-2.0`
++CXXFLAGS  += `pkg-config --cflags gtk+-3.0`
++LDFLAGS += `pkg-config --libs   gtk+-3.0`
+ #treat as system headers so that warnings are hidden:
+-CXXFLAGS  += -isystem/usr/include/gtk-2.0
++CXXFLAGS  += -isystem@gtk3-dev@/include/gtk-3.0
+ 
+ #support for SELinux (optional)
+ SELINUX_EXISTING=$(shell pkg-config --exists libselinux && echo YES)
+diff --git a/FreeFileSync/Source/RealTimeSync/Makefile b/FreeFileSync/Source/RealTimeSync/Makefile
+index 0be46c9..f510284 100644
+--- a/FreeFileSync/Source/RealTimeSync/Makefile
++++ b/FreeFileSync/Source/RealTimeSync/Makefile
+@@ -1,5 +1,5 @@
+ CXX ?= g++
+-exeName = RealTimeSync_$(shell arch)
++exeName = RealTimeSync
+ 
+ CXXFLAGS += -std=c++23 -pipe -DWXINTL_NO_GETTEXT_MACRO -I../../.. -I../../../zenXml -include "zen/i18n.h" -include "zen/warn_static.h" \
+            -Wall -Wfatal-errors -Wmissing-include-dirs -Wswitch-enum -Wcast-align -Wnon-virtual-dtor -Wno-unused-function -Wshadow -Wno-maybe-uninitialized \
+@@ -8,9 +8,10 @@ CXXFLAGS += -std=c++23 -pipe -DWXINTL_NO_GETTEXT_MACRO -I../../.. -I../../../zen
+ LDFLAGS += -s `wx-config --libs std, aui, richtext --debug=no` -pthread
+ 
+ #Gtk - support "no button border"
+-CXXFLAGS  += `pkg-config --cflags gtk+-2.0`
++CXXFLAGS  += `pkg-config --cflags gtk+-3.0`
++LDFLAGS += `pkg-config --libs   gtk+-3.0`
+ #treat as system headers so that warnings are hidden:
+-CXXFLAGS  += -isystem/usr/include/gtk-2.0
++CXXFLAGS  += -isystem@gtk3-dev@/include/gtk-3.0
+ 
+ cppFiles=
+ cppFiles+=application.cpp
diff --git a/pkgs/by-name/fr/freefilesync/package.nix b/pkgs/by-name/fr/freefilesync/package.nix
index d44beae80ccc..78233f1683a4 100644
--- a/pkgs/by-name/fr/freefilesync/package.nix
+++ b/pkgs/by-name/fr/freefilesync/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
+  replaceVars,
   fetchDebianPatch,
   fetchFromGitHub,
   copyDesktopItems,
@@ -41,7 +41,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "freefilesync";
-  version = "14.0";
+  version = "14.2";
 
   src = fetchurl {
     url = "https://freefilesync.org/download/FreeFileSync_${finalAttrs.version}_Source.zip";
@@ -50,31 +50,22 @@ stdenv.mkDerivation (finalAttrs: {
       rm -f $out
       tryDownload "$url"
     '';
-    hash = "sha256-qxt6fpJT0jKcSYJ+WVneks6PI18/wwSc5H84qICegag=";
+    hash = "sha256-xwIvoeWu/hgTHwAgs39nlfb3UBK/TI3yoG+9RRmw+2o=";
   };
 
   sourceRoot = ".";
 
-  # Patches from Debian
   patches = [
     # Disable loading of the missing Animal.dat
-    (fetchpatch {
-      url = "https://sources.debian.org/data/main/f/freefilesync/13.3-1/debian/patches/ffs_devuan.patch";
-      excludes = [ "FreeFileSync/Source/ffs_paths.cpp" ];
-      hash = "sha256-cW0Y9+ByQWGzMU4NFRSkW46KkxQB4jRZotHlCFniv5o=";
-    })
+    ./skip-missing-Animal.dat.patch
     # Fix build with GTK 3
-    (fetchDebianPatch {
-      pname = "freefilesync";
-      version = "13.3";
-      debianRevision = "1";
-      patch = "ffs_devuan_gtk3.patch";
-      hash = "sha256-0n58Np4JI3hYK/CRBytkPHl9Jp4xK+IRjgUvoYti/f4=";
+    (replaceVars ./Makefile.patch {
+      gtk3-dev = lib.getDev gtk3;
     })
     # Fix build with vanilla wxWidgets
     (fetchDebianPatch {
       pname = "freefilesync";
-      version = "13.3";
+      version = "13.7";
       debianRevision = "1";
       patch = "Disable_wxWidgets_uncaught_exception_handling.patch";
       hash = "sha256-Fem7eDDKSqPFU/t12Jco8OmYC8FM9JgB4/QVy/ouvbI=";
diff --git a/pkgs/by-name/fr/freefilesync/skip-missing-Animal.dat.patch b/pkgs/by-name/fr/freefilesync/skip-missing-Animal.dat.patch
new file mode 100644
index 000000000000..519268e295b3
--- /dev/null
+++ b/pkgs/by-name/fr/freefilesync/skip-missing-Animal.dat.patch
@@ -0,0 +1,57 @@
+diff --git a/FreeFileSync/Source/ui/gui_generated.cpp b/FreeFileSync/Source/ui/gui_generated.cpp
+index a40eea3..23ec896 100644
+--- a/FreeFileSync/Source/ui/gui_generated.cpp
++++ b/FreeFileSync/Source/ui/gui_generated.cpp
+@@ -5573,8 +5573,6 @@ AboutDlgGenerated::AboutDlgGenerated( wxWindow* parent, wxWindowID id, const wxS
+ 	wxBoxSizer* bSizer183;
+ 	bSizer183 = new wxBoxSizer( wxHORIZONTAL );
+ 
+-	m_bitmapAnimalSmall = new wxStaticBitmap( m_panelDonate, wxID_ANY, wxNullBitmap, wxDefaultPosition, wxDefaultSize, 0 );
+-	bSizer183->Add( m_bitmapAnimalSmall, 0, wxALIGN_CENTER_VERTICAL|wxALL, 5 );
+ 
+ 	wxPanel* m_panel39;
+ 	m_panel39 = new wxPanel( m_panelDonate, wxID_ANY, wxDefaultPosition, wxDefaultSize, wxTAB_TRAVERSAL );
+@@ -5587,13 +5585,11 @@ AboutDlgGenerated::AboutDlgGenerated( wxWindow* parent, wxWindowID id, const wxS
+ 	m_staticTextDonate->Wrap( -1 );
+ 	m_staticTextDonate->SetForegroundColour( wxColour( 0, 0, 0 ) );
+ 
+-	bSizer184->Add( m_staticTextDonate, 0, wxALIGN_CENTER_HORIZONTAL|wxLEFT|wxALIGN_CENTER_VERTICAL, 10 );
+ 
+ 
+ 	m_panel39->SetSizer( bSizer184 );
+ 	m_panel39->Layout();
+ 	bSizer184->Fit( m_panel39 );
+-	bSizer183->Add( m_panel39, 1, wxTOP|wxBOTTOM|wxRIGHT|wxEXPAND, 5 );
+ 
+ 
+ 	m_panelDonate->SetSizer( bSizer183 );
+diff --git a/FreeFileSync/Source/ui/small_dlgs.cpp b/FreeFileSync/Source/ui/small_dlgs.cpp
+index 933fe81..734201f 100644
+--- a/FreeFileSync/Source/ui/small_dlgs.cpp
++++ b/FreeFileSync/Source/ui/small_dlgs.cpp
+@@ -137,9 +137,6 @@ AboutDlg::AboutDlg(wxWindow* parent) : AboutDlgGenerated(parent)
+ 
+     wxImage::AddHandler(new wxJPEGHandler /*ownership passed*/); //activate support for .jpg files
+ 
+-    wxImage animalImg(utfTo<wxString>(appendPath(getResourceDirPath(), Zstr("Animal.dat"))), wxBITMAP_TYPE_JPEG);
+-    convertToVanillaImage(animalImg);
+-    assert(animalImg.IsOk());
+ 
+     //--------------------------------------------------------------------------
+     //have animal + text match *final* dialog width
+@@ -150,13 +147,11 @@ AboutDlg::AboutDlg(wxWindow* parent) : AboutDlgGenerated(parent)
+ #endif
+ 
+     {
+-        const int imageWidth = (m_panelDonate->GetSize().GetWidth() - 5 - 5 - 5 /* grey border*/) / 2;
+-        const int textWidth  =  m_panelDonate->GetSize().GetWidth() - 5 - 5 - 5 - imageWidth;
++        const int textWidth  =  m_panelDonate->GetSize().GetWidth();
+ 
+-        setImage(*m_bitmapAnimalSmall, shrinkImage(animalImg, wxsizeToScreen(imageWidth), -1 /*maxHeight*/));
+ 
+         m_staticTextDonate->Show();
+-        m_staticTextDonate->Wrap(textWidth - 10 /*left gap*/); //wrap *after* changing font size
++        m_staticTextDonate->Wrap(textWidth - 20); //wrap *after* changing font size
+     }
+     //--------------------------------------------------------------------------
+ 

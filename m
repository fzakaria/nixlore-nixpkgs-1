From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] comical: move to pkgs/by-name
Date: Tue, 31 Dec 2024 08:52:29 +0000
Message-ID: <369606.patch.15c084508e6b@nixpkgs.nixlore.dev>
In-Reply-To: <369606@nixpkgs.nixlore.dev>
References: <369606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369606/commits/15c084508e6b2b2dae714b4b4a09f09bd89ccdb7
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/graphics/comical/default.nix |  55 -------
 .../graphics/comical/wxgtk-3.2.patch          | 139 ------------------
 pkgs/by-name/co/comical/package.nix           |  50 +++++++
 pkgs/by-name/co/comical/wxgtk-3.2.patch       | 139 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 -
 5 files changed, 189 insertions(+), 198 deletions(-)
 delete mode 100644 pkgs/applications/graphics/comical/default.nix
 delete mode 100644 pkgs/applications/graphics/comical/wxgtk-3.2.patch
 create mode 100644 pkgs/by-name/co/comical/package.nix
 create mode 100644 pkgs/by-name/co/comical/wxgtk-3.2.patch

diff --git a/pkgs/applications/graphics/comical/default.nix b/pkgs/applications/graphics/comical/default.nix
deleted file mode 100644
index 4fcbd1e98eeb..000000000000
--- a/pkgs/applications/graphics/comical/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  hexdump,
-  wxGTK32,
-  zlib,
-  Cocoa,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "comical";
-  version = "0.8";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/comical/comical-${version}.tar.gz";
-    hash = "sha256-C2UnzAayWpNwQfHrJI0P2IHPBVNiCXA2uTmBf3hauF4=";
-  };
-
-  patches = [
-    ./wxgtk-3.2.patch
-  ];
-
-  nativeBuildInputs = [
-    hexdump
-  ];
-
-  buildInputs =
-    [
-      wxGTK32
-      zlib
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      Cocoa
-    ];
-
-  makeFlags = [
-    "prefix=${placeholder "out"}"
-    "CC=${stdenv.cc.targetPrefix}cc"
-    "CXX=${stdenv.cc.targetPrefix}c++"
-  ];
-
-  preInstall = ''
-    mkdir -p $out/bin
-  '';
-
-  meta = {
-    description = "Viewer of CBR and CBZ files, often used to store scanned comics";
-    homepage = "https://comical.sourceforge.net/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ wegank ];
-    platforms = with lib.platforms; unix;
-    mainProgram = "comical";
-  };
-}
diff --git a/pkgs/applications/graphics/comical/wxgtk-3.2.patch b/pkgs/applications/graphics/comical/wxgtk-3.2.patch
deleted file mode 100644
index 72bafd733ce3..000000000000
--- a/pkgs/applications/graphics/comical/wxgtk-3.2.patch
+++ /dev/null
@@ -1,139 +0,0 @@
-diff --git a/Makefile b/Makefile
-index a648e72..0387ac1 100644
---- a/Makefile
-+++ b/Makefile
-@@ -1,5 +1,5 @@
--CC = `wx-config --cxx`
--LDFLAGS = `wx-config --libs` -Lunrar -lunrar -Lunzip -lminiunzip
-+WX_CC = `wx-config --cxx`
-+LDFLAGS = `wx-config --libs` -Lunrar -lunrar -Lunzip -lminiunzip -lz
- INSTALL = install
- INSTALL_PROGRAM = $(INSTALL)
- prefix = /usr/local
-@@ -13,7 +13,7 @@ OBJS = $(patsubst %.cpp,%.o,$(wildcard src/*.cpp))
- all: comical
- 
- comical: $(OBJS) unrar/libunrar.a unzip/libminiunzip.a
--	$(CC) -o $@ $(OBJS) $(LDFLAGS)
-+	$(WX_CC) -o $@ $(OBJS) $(LDFLAGS)
- 
- $(OBJS):
- 	$(MAKE) -C src
-diff --git a/src/ComicalApp.cpp b/src/ComicalApp.cpp
-index 0c004cd..667e75e 100644
---- a/src/ComicalApp.cpp
-+++ b/src/ComicalApp.cpp
-@@ -28,6 +28,7 @@
- #include "ComicalApp.h"
- #include "ComicalFrame.h"
- #include <wx/log.h>
-+#include <wx/icon.h>
- 
- #if !defined(__WXMAC__) && !defined(__WXCOCOA__) && !defined(__WXMSW__) && !defined(__WXPM__)
- #include "../Comical Icons/comical.xpm"
-diff --git a/src/ComicalCanvas.cpp b/src/ComicalCanvas.cpp
-index 75da72f..febce50 100644
---- a/src/ComicalCanvas.cpp
-+++ b/src/ComicalCanvas.cpp
-@@ -792,11 +792,11 @@ void ComicalCanvas::OnKeyDown(wxKeyEvent& event)
- 	
- 	switch(event.GetKeyCode()) {
- 
--	case WXK_PRIOR:
-+	case WXK_PAGEUP:
- 		PrevPageTurn();
- 		break;
- 
--	case WXK_NEXT:
-+	case WXK_PAGEDOWN:
- 		NextPageTurn();
- 		break;
- 
-diff --git a/src/ComicalFrame.cpp b/src/ComicalFrame.cpp
-index 2256be8..154fd6d 100644
---- a/src/ComicalFrame.cpp
-+++ b/src/ComicalFrame.cpp
-@@ -240,7 +240,7 @@ ComicalFrame::ComicalFrame(const wxString& title, const wxPoint& pos, const wxSi
- 	toolbarSizer->AddSpacer(10);
- 	toolbarSizer->Add(toolBarNav, 0, wxALIGN_CENTER, 0);
- 	toolbarSizer->AddSpacer(10);
--	toolbarSizer->Add(labelRight, 1, wxALIGN_RIGHT | wxALIGN_CENTER_VERTICAL, 0);
-+	toolbarSizer->Add(labelRight, 1, wxALIGN_CENTER_VERTICAL, 0);
- 	toolbarSizer->Layout();
- 	bookPanelSizer->Add(toolbarSizer, 0, wxEXPAND, 0);
- 	frameSizer->Add(bookPanelSizer, 1, wxEXPAND);
-@@ -279,12 +279,12 @@ void ComicalFrame::OnClose(wxCloseEvent& event)
- 
- 	wxRect frameDim = GetRect();
- 	config->Write(wxT("CacheLength"), (int) cacheLen);
--	config->Write(wxT("Zoom"), zoom);
-+	config->Write(wxT("Zoom"), (int) zoom);
- 	config->Write(wxT("ZoomLevel"), zoomLevel);
- 	config->Write(wxT("FitOnlyOversize"), fitOnlyOversize);
--	config->Write(wxT("Filter"), filter);
--	config->Write(wxT("Mode"), mode);
--	config->Write(wxT("Direction"), direction);
-+	config->Write(wxT("Filter"), (int) filter);
-+	config->Write(wxT("Mode"), (int) mode);
-+	config->Write(wxT("Direction"), (int) direction);
- 	config->Write(wxT("FrameWidth"), frameDim.width);
- 	config->Write(wxT("FrameHeight"), frameDim.height);
- 	config->Write(wxT("FrameX"), frameDim.x);
-@@ -309,7 +309,7 @@ void ComicalFrame::OnOpen(wxCommandEvent& event)
- {
- 	wxString cwd;
- 	config->Read(wxT("CWD"), &cwd);
--	wxString filename = wxFileSelector(wxT("Open a Comic Book"), cwd, wxT(""), wxT(""), wxT("Comic Books (*.cbr,*.cbz,*.rar,*.zip)|*.cbr;*.CBR;*.cbz;*.CBZ;*.rar;*.RAR;*.zip;*.ZIP"), wxOPEN | wxCHANGE_DIR | wxFILE_MUST_EXIST, this);
-+	wxString filename = wxFileSelector(wxT("Open a Comic Book"), cwd, wxT(""), wxT(""), wxT("Comic Books (*.cbr,*.cbz,*.rar,*.zip)|*.cbr;*.CBR;*.cbz;*.CBZ;*.rar;*.RAR;*.zip;*.ZIP"), wxFD_OPEN | wxFD_CHANGE_DIR | wxFD_FILE_MUST_EXIST, this);
- 
- 	if (!filename.empty())
- 		OpenFile(filename);
-diff --git a/src/ComicalManager.cpp b/src/ComicalManager.cpp
-index 12d8334..b10d8fa 100644
---- a/src/ComicalManager.cpp
-+++ b/src/ComicalManager.cpp
-@@ -27,7 +27,7 @@
- 
- #include "ComicalManager.h"
- 
--ComicalManager::ComicalManager(ComicalFrame *_frame) : wxDocManager(wxDEFAULT_DOCMAN_FLAGS, false), frame(_frame)
-+ComicalManager::ComicalManager(ComicalFrame *_frame) : wxDocManager(0, false), frame(_frame)
- {
- }
- 
-diff --git a/src/Makefile b/src/Makefile
-index 2a7dc3b..e0a9874 100644
---- a/src/Makefile
-+++ b/src/Makefile
-@@ -1,3 +1,4 @@
-+WX_CC = `wx-config --cxx`
- INCLUDE = -I../unrar -I../unzip
- CFLAGS = -O2 -Wall -pipe
- CPPFLAGS = `wx-config --cxxflags` $(CFLAGS) -D_UNIX $(INCLUDE)
-@@ -21,11 +22,11 @@ all: $(OBJS)
- 	@echo -e "};\n\n#endif" >> $@
- 
- %.o : %.cpp
--	$(CC) $(CPPFLAGS) -c -o $*.o $<
-+	$(WX_CC) $(CPPFLAGS) -c -o $*.o $<
- 
- %.d : %.cpp
- 	@set -e; rm -f $@; \
--	 $(CC) -MM -MG $(CPPFLAGS) -MT '$*.o' $< > $@.$$$$; \
-+	 $(WX_CC) -MM -MG $(CPPFLAGS) -MT '$*.o' $< > $@.$$$$; \
- 	 sed 's,\($*\)\.o[ :]*,\1.o $@ : ,g' < $@.$$$$ > $@; \
- 	 rm -f $@.$$$$
- 
-diff --git a/unzip/unzip.h b/unzip/unzip.h
-index b247937..5bb6a69 100644
---- a/unzip/unzip.h
-+++ b/unzip/unzip.h
-@@ -50,7 +50,7 @@ extern "C" {
- #endif
- 
- #ifndef _ZLIB_H
--#include "zlib.h"
-+#include <zlib.h>
- #endif
- 
- #ifndef _ZLIBIOAPI_H
diff --git a/pkgs/by-name/co/comical/package.nix b/pkgs/by-name/co/comical/package.nix
new file mode 100644
index 000000000000..c008f2ce20bb
--- /dev/null
+++ b/pkgs/by-name/co/comical/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  hexdump,
+  wxGTK32,
+  zlib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "comical";
+  version = "0.8";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/comical/comical-${version}.tar.gz";
+    hash = "sha256-C2UnzAayWpNwQfHrJI0P2IHPBVNiCXA2uTmBf3hauF4=";
+  };
+
+  patches = [
+    ./wxgtk-3.2.patch
+  ];
+
+  nativeBuildInputs = [
+    hexdump
+  ];
+
+  buildInputs = [
+    wxGTK32
+    zlib
+  ];
+
+  makeFlags = [
+    "prefix=${placeholder "out"}"
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "CXX=${stdenv.cc.targetPrefix}c++"
+  ];
+
+  preInstall = ''
+    mkdir -p $out/bin
+  '';
+
+  meta = {
+    description = "Viewer of CBR and CBZ files, often used to store scanned comics";
+    homepage = "https://comical.sourceforge.net/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ wegank ];
+    platforms = with lib.platforms; unix;
+    mainProgram = "comical";
+  };
+}
diff --git a/pkgs/by-name/co/comical/wxgtk-3.2.patch b/pkgs/by-name/co/comical/wxgtk-3.2.patch
new file mode 100644
index 000000000000..72bafd733ce3
--- /dev/null
+++ b/pkgs/by-name/co/comical/wxgtk-3.2.patch
@@ -0,0 +1,139 @@
+diff --git a/Makefile b/Makefile
+index a648e72..0387ac1 100644
+--- a/Makefile
++++ b/Makefile
+@@ -1,5 +1,5 @@
+-CC = `wx-config --cxx`
+-LDFLAGS = `wx-config --libs` -Lunrar -lunrar -Lunzip -lminiunzip
++WX_CC = `wx-config --cxx`
++LDFLAGS = `wx-config --libs` -Lunrar -lunrar -Lunzip -lminiunzip -lz
+ INSTALL = install
+ INSTALL_PROGRAM = $(INSTALL)
+ prefix = /usr/local
+@@ -13,7 +13,7 @@ OBJS = $(patsubst %.cpp,%.o,$(wildcard src/*.cpp))
+ all: comical
+ 
+ comical: $(OBJS) unrar/libunrar.a unzip/libminiunzip.a
+-	$(CC) -o $@ $(OBJS) $(LDFLAGS)
++	$(WX_CC) -o $@ $(OBJS) $(LDFLAGS)
+ 
+ $(OBJS):
+ 	$(MAKE) -C src
+diff --git a/src/ComicalApp.cpp b/src/ComicalApp.cpp
+index 0c004cd..667e75e 100644
+--- a/src/ComicalApp.cpp
++++ b/src/ComicalApp.cpp
+@@ -28,6 +28,7 @@
+ #include "ComicalApp.h"
+ #include "ComicalFrame.h"
+ #include <wx/log.h>
++#include <wx/icon.h>
+ 
+ #if !defined(__WXMAC__) && !defined(__WXCOCOA__) && !defined(__WXMSW__) && !defined(__WXPM__)
+ #include "../Comical Icons/comical.xpm"
+diff --git a/src/ComicalCanvas.cpp b/src/ComicalCanvas.cpp
+index 75da72f..febce50 100644
+--- a/src/ComicalCanvas.cpp
++++ b/src/ComicalCanvas.cpp
+@@ -792,11 +792,11 @@ void ComicalCanvas::OnKeyDown(wxKeyEvent& event)
+ 	
+ 	switch(event.GetKeyCode()) {
+ 
+-	case WXK_PRIOR:
++	case WXK_PAGEUP:
+ 		PrevPageTurn();
+ 		break;
+ 
+-	case WXK_NEXT:
++	case WXK_PAGEDOWN:
+ 		NextPageTurn();
+ 		break;
+ 
+diff --git a/src/ComicalFrame.cpp b/src/ComicalFrame.cpp
+index 2256be8..154fd6d 100644
+--- a/src/ComicalFrame.cpp
++++ b/src/ComicalFrame.cpp
+@@ -240,7 +240,7 @@ ComicalFrame::ComicalFrame(const wxString& title, const wxPoint& pos, const wxSi
+ 	toolbarSizer->AddSpacer(10);
+ 	toolbarSizer->Add(toolBarNav, 0, wxALIGN_CENTER, 0);
+ 	toolbarSizer->AddSpacer(10);
+-	toolbarSizer->Add(labelRight, 1, wxALIGN_RIGHT | wxALIGN_CENTER_VERTICAL, 0);
++	toolbarSizer->Add(labelRight, 1, wxALIGN_CENTER_VERTICAL, 0);
+ 	toolbarSizer->Layout();
+ 	bookPanelSizer->Add(toolbarSizer, 0, wxEXPAND, 0);
+ 	frameSizer->Add(bookPanelSizer, 1, wxEXPAND);
+@@ -279,12 +279,12 @@ void ComicalFrame::OnClose(wxCloseEvent& event)
+ 
+ 	wxRect frameDim = GetRect();
+ 	config->Write(wxT("CacheLength"), (int) cacheLen);
+-	config->Write(wxT("Zoom"), zoom);
++	config->Write(wxT("Zoom"), (int) zoom);
+ 	config->Write(wxT("ZoomLevel"), zoomLevel);
+ 	config->Write(wxT("FitOnlyOversize"), fitOnlyOversize);
+-	config->Write(wxT("Filter"), filter);
+-	config->Write(wxT("Mode"), mode);
+-	config->Write(wxT("Direction"), direction);
++	config->Write(wxT("Filter"), (int) filter);
++	config->Write(wxT("Mode"), (int) mode);
++	config->Write(wxT("Direction"), (int) direction);
+ 	config->Write(wxT("FrameWidth"), frameDim.width);
+ 	config->Write(wxT("FrameHeight"), frameDim.height);
+ 	config->Write(wxT("FrameX"), frameDim.x);
+@@ -309,7 +309,7 @@ void ComicalFrame::OnOpen(wxCommandEvent& event)
+ {
+ 	wxString cwd;
+ 	config->Read(wxT("CWD"), &cwd);
+-	wxString filename = wxFileSelector(wxT("Open a Comic Book"), cwd, wxT(""), wxT(""), wxT("Comic Books (*.cbr,*.cbz,*.rar,*.zip)|*.cbr;*.CBR;*.cbz;*.CBZ;*.rar;*.RAR;*.zip;*.ZIP"), wxOPEN | wxCHANGE_DIR | wxFILE_MUST_EXIST, this);
++	wxString filename = wxFileSelector(wxT("Open a Comic Book"), cwd, wxT(""), wxT(""), wxT("Comic Books (*.cbr,*.cbz,*.rar,*.zip)|*.cbr;*.CBR;*.cbz;*.CBZ;*.rar;*.RAR;*.zip;*.ZIP"), wxFD_OPEN | wxFD_CHANGE_DIR | wxFD_FILE_MUST_EXIST, this);
+ 
+ 	if (!filename.empty())
+ 		OpenFile(filename);
+diff --git a/src/ComicalManager.cpp b/src/ComicalManager.cpp
+index 12d8334..b10d8fa 100644
+--- a/src/ComicalManager.cpp
++++ b/src/ComicalManager.cpp
+@@ -27,7 +27,7 @@
+ 
+ #include "ComicalManager.h"
+ 
+-ComicalManager::ComicalManager(ComicalFrame *_frame) : wxDocManager(wxDEFAULT_DOCMAN_FLAGS, false), frame(_frame)
++ComicalManager::ComicalManager(ComicalFrame *_frame) : wxDocManager(0, false), frame(_frame)
+ {
+ }
+ 
+diff --git a/src/Makefile b/src/Makefile
+index 2a7dc3b..e0a9874 100644
+--- a/src/Makefile
++++ b/src/Makefile
+@@ -1,3 +1,4 @@
++WX_CC = `wx-config --cxx`
+ INCLUDE = -I../unrar -I../unzip
+ CFLAGS = -O2 -Wall -pipe
+ CPPFLAGS = `wx-config --cxxflags` $(CFLAGS) -D_UNIX $(INCLUDE)
+@@ -21,11 +22,11 @@ all: $(OBJS)
+ 	@echo -e "};\n\n#endif" >> $@
+ 
+ %.o : %.cpp
+-	$(CC) $(CPPFLAGS) -c -o $*.o $<
++	$(WX_CC) $(CPPFLAGS) -c -o $*.o $<
+ 
+ %.d : %.cpp
+ 	@set -e; rm -f $@; \
+-	 $(CC) -MM -MG $(CPPFLAGS) -MT '$*.o' $< > $@.$$$$; \
++	 $(WX_CC) -MM -MG $(CPPFLAGS) -MT '$*.o' $< > $@.$$$$; \
+ 	 sed 's,\($*\)\.o[ :]*,\1.o $@ : ,g' < $@.$$$$ > $@; \
+ 	 rm -f $@.$$$$
+ 
+diff --git a/unzip/unzip.h b/unzip/unzip.h
+index b247937..5bb6a69 100644
+--- a/unzip/unzip.h
++++ b/unzip/unzip.h
+@@ -50,7 +50,7 @@ extern "C" {
+ #endif
+ 
+ #ifndef _ZLIB_H
+-#include "zlib.h"
++#include <zlib.h>
+ #endif
+ 
+ #ifndef _ZLIBIOAPI_H
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 844ba5a100d6..e8c8b6405561 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13339,10 +13339,6 @@ with pkgs;
   cudatext-gtk = callPackage ../applications/editors/cudatext { widgetset = "gtk2"; };
   cudatext = cudatext-qt;
 
-  comical = callPackage ../applications/graphics/comical {
-    inherit (darwin.apple_sdk.frameworks) Cocoa;
-  };
-
   cqrlog = callPackage ../applications/radio/cqrlog {
     hamlib = hamlib_4;
   };

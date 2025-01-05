From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] wxhexeditor: move to pkgs/by-name
Date: Sun, 05 Jan 2025 14:47:47 +0000
Message-ID: <371146.patch.6e1c6c4d4b49@nixpkgs.nixlore.dev>
In-Reply-To: <371146@nixpkgs.nixlore.dev>
References: <371146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371146/commits/6e1c6c4d4b49f486ea9c358ad1937e2eeba9a5c1
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/wxhexeditor/default.nix           | 86 -------------------
 .../wxhexeditor/missing-semicolon.patch       | 35 --------
 .../wx/wxhexeditor/missing-semicolon.patch    | 35 ++++++++
 pkgs/by-name/wx/wxhexeditor/package.nix       | 86 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 5 files changed, 122 insertions(+), 122 deletions(-)
 delete mode 100644 pkgs/applications/editors/wxhexeditor/default.nix
 delete mode 100644 pkgs/applications/editors/wxhexeditor/missing-semicolon.patch
 create mode 100644 pkgs/by-name/wx/wxhexeditor/missing-semicolon.patch
 create mode 100644 pkgs/by-name/wx/wxhexeditor/package.nix

diff --git a/pkgs/applications/editors/wxhexeditor/default.nix b/pkgs/applications/editors/wxhexeditor/default.nix
deleted file mode 100644
index 9dda57287fc4..000000000000
--- a/pkgs/applications/editors/wxhexeditor/default.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  autoconf,
-  automake,
-  gettext,
-  libtool,
-  python3,
-  wxGTK,
-  openmp,
-  Cocoa,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "wxHexEditor";
-  version = "0.24";
-
-  src = fetchFromGitHub {
-    repo = "wxHexEditor";
-    owner = "EUA";
-    rev = "v${version}";
-    sha256 = "08xnhaif8syv1fa0k6lc3jm7yg2k50b02lyds8w0jyzh4xi5crqj";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    autoconf
-    automake
-    gettext
-    libtool
-    python3
-    wxGTK
-  ];
-
-  buildInputs =
-    lib.optionals stdenv.cc.isClang [
-      openmp
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      Cocoa
-    ];
-
-  preConfigure = "patchShebangs .";
-
-  prePatch =
-    ''
-      substituteInPlace Makefile --replace "/usr" "$out"
-      substituteInPlace Makefile --replace "mhash; ./configure" "mhash; ./configure --prefix=$out"
-    ''
-    + lib.optionalString stdenv.cc.isClang ''
-      substituteInPlace Makefile --replace "-lgomp" "-lomp"
-    '';
-
-  patches = [
-    # https://github.com/EUA/wxHexEditor/issues/90
-    (fetchpatch {
-      url = "https://github.com/EUA/wxHexEditor/commit/d0fa3ddc3e9dc9b05f90b650991ef134f74eed01.patch";
-      sha256 = "1wcb70hrnhq72frj89prcqylpqs74xrfz3kdfdkq84p5qfz9svyj";
-    })
-    ./missing-semicolon.patch
-  ];
-
-  makeFlags = lib.optionals stdenv.cc.isGNU [ "OPTFLAGS=-fopenmp" ];
-
-  meta = {
-    description = "Hex Editor / Disk Editor for Huge Files or Devices";
-    longDescription = ''
-      This is not an ordinary hex editor, but could work as low level disk editor too.
-      If you have problems with your HDD or partition, you can recover your data from HDD or
-      from partition via editing sectors in raw hex.
-      You can edit your partition tables or you could recover files from File System by hand
-      with help of wxHexEditor.
-      Or you might want to analyze your big binary files, partitions, devices... If you need
-      a good reverse engineer tool like a good hex editor, you welcome.
-      wxHexEditor could edit HDD/SDD disk devices or partitions in raw up to exabyte sizes.
-    '';
-    homepage = "http://www.wxhexeditor.org/";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ wegank ];
-    mainProgram = "wxHexEditor";
-  };
-}
diff --git a/pkgs/applications/editors/wxhexeditor/missing-semicolon.patch b/pkgs/applications/editors/wxhexeditor/missing-semicolon.patch
deleted file mode 100644
index 75722c9c7c55..000000000000
--- a/pkgs/applications/editors/wxhexeditor/missing-semicolon.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-diff --git a/src/HexDialogs.cpp b/src/HexDialogs.cpp
-index 091a6f9..12e6a78 100644
---- a/src/HexDialogs.cpp
-+++ b/src/HexDialogs.cpp
-@@ -420,7 +420,7 @@ void FindDialog::OnChar( wxKeyEvent& event ){
- 	}
-
- void FindDialog::EventHandler( wxCommandEvent& event ){
--	WX_CLEAR_ARRAY(parent->HighlightArray )
-+	WX_CLEAR_ARRAY(parent->HighlightArray );
- 	parent->HighlightArray.Shrink();
-
- 	if( event.GetId() == btnFind->GetId())
-diff --git a/src/HexEditorCtrl/HexEditorCtrl.cpp b/src/HexEditorCtrl/HexEditorCtrl.cpp
-index 7a3b0e2..f12097f 100644
---- a/src/HexEditorCtrl/HexEditorCtrl.cpp
-+++ b/src/HexEditorCtrl/HexEditorCtrl.cpp
-@@ -64,9 +64,9 @@ HexEditorCtrl::~HexEditorCtrl( void ){
- 	Dynamic_Disconnector();
- 	Clear();
-
--	WX_CLEAR_ARRAY(MainTagArray)
--	WX_CLEAR_ARRAY(HighlightArray)
--   WX_CLEAR_ARRAY(CompareArray)
-+	WX_CLEAR_ARRAY(MainTagArray);
-+	WX_CLEAR_ARRAY(HighlightArray);
-+   WX_CLEAR_ARRAY(CompareArray);
-
-    MainTagArray.Shrink();
-    HighlightArray.Shrink();
-@@ -1224,4 +1224,3 @@ void wxHugeScrollBar::OnOffsetScroll( wxScrollEvent& event ){
- #endif
- 	event.Skip();
- 	}
--
diff --git a/pkgs/by-name/wx/wxhexeditor/missing-semicolon.patch b/pkgs/by-name/wx/wxhexeditor/missing-semicolon.patch
new file mode 100644
index 000000000000..75722c9c7c55
--- /dev/null
+++ b/pkgs/by-name/wx/wxhexeditor/missing-semicolon.patch
@@ -0,0 +1,35 @@
+diff --git a/src/HexDialogs.cpp b/src/HexDialogs.cpp
+index 091a6f9..12e6a78 100644
+--- a/src/HexDialogs.cpp
++++ b/src/HexDialogs.cpp
+@@ -420,7 +420,7 @@ void FindDialog::OnChar( wxKeyEvent& event ){
+ 	}
+
+ void FindDialog::EventHandler( wxCommandEvent& event ){
+-	WX_CLEAR_ARRAY(parent->HighlightArray )
++	WX_CLEAR_ARRAY(parent->HighlightArray );
+ 	parent->HighlightArray.Shrink();
+
+ 	if( event.GetId() == btnFind->GetId())
+diff --git a/src/HexEditorCtrl/HexEditorCtrl.cpp b/src/HexEditorCtrl/HexEditorCtrl.cpp
+index 7a3b0e2..f12097f 100644
+--- a/src/HexEditorCtrl/HexEditorCtrl.cpp
++++ b/src/HexEditorCtrl/HexEditorCtrl.cpp
+@@ -64,9 +64,9 @@ HexEditorCtrl::~HexEditorCtrl( void ){
+ 	Dynamic_Disconnector();
+ 	Clear();
+
+-	WX_CLEAR_ARRAY(MainTagArray)
+-	WX_CLEAR_ARRAY(HighlightArray)
+-   WX_CLEAR_ARRAY(CompareArray)
++	WX_CLEAR_ARRAY(MainTagArray);
++	WX_CLEAR_ARRAY(HighlightArray);
++   WX_CLEAR_ARRAY(CompareArray);
+
+    MainTagArray.Shrink();
+    HighlightArray.Shrink();
+@@ -1224,4 +1224,3 @@ void wxHugeScrollBar::OnOffsetScroll( wxScrollEvent& event ){
+ #endif
+ 	event.Skip();
+ 	}
+-
diff --git a/pkgs/by-name/wx/wxhexeditor/package.nix b/pkgs/by-name/wx/wxhexeditor/package.nix
new file mode 100644
index 000000000000..9dda57287fc4
--- /dev/null
+++ b/pkgs/by-name/wx/wxhexeditor/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  autoconf,
+  automake,
+  gettext,
+  libtool,
+  python3,
+  wxGTK,
+  openmp,
+  Cocoa,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wxHexEditor";
+  version = "0.24";
+
+  src = fetchFromGitHub {
+    repo = "wxHexEditor";
+    owner = "EUA";
+    rev = "v${version}";
+    sha256 = "08xnhaif8syv1fa0k6lc3jm7yg2k50b02lyds8w0jyzh4xi5crqj";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    gettext
+    libtool
+    python3
+    wxGTK
+  ];
+
+  buildInputs =
+    lib.optionals stdenv.cc.isClang [
+      openmp
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      Cocoa
+    ];
+
+  preConfigure = "patchShebangs .";
+
+  prePatch =
+    ''
+      substituteInPlace Makefile --replace "/usr" "$out"
+      substituteInPlace Makefile --replace "mhash; ./configure" "mhash; ./configure --prefix=$out"
+    ''
+    + lib.optionalString stdenv.cc.isClang ''
+      substituteInPlace Makefile --replace "-lgomp" "-lomp"
+    '';
+
+  patches = [
+    # https://github.com/EUA/wxHexEditor/issues/90
+    (fetchpatch {
+      url = "https://github.com/EUA/wxHexEditor/commit/d0fa3ddc3e9dc9b05f90b650991ef134f74eed01.patch";
+      sha256 = "1wcb70hrnhq72frj89prcqylpqs74xrfz3kdfdkq84p5qfz9svyj";
+    })
+    ./missing-semicolon.patch
+  ];
+
+  makeFlags = lib.optionals stdenv.cc.isGNU [ "OPTFLAGS=-fopenmp" ];
+
+  meta = {
+    description = "Hex Editor / Disk Editor for Huge Files or Devices";
+    longDescription = ''
+      This is not an ordinary hex editor, but could work as low level disk editor too.
+      If you have problems with your HDD or partition, you can recover your data from HDD or
+      from partition via editing sectors in raw hex.
+      You can edit your partition tables or you could recover files from File System by hand
+      with help of wxHexEditor.
+      Or you might want to analyze your big binary files, partitions, devices... If you need
+      a good reverse engineer tool like a good hex editor, you welcome.
+      wxHexEditor could edit HDD/SDD disk devices or partitions in raw up to exabyte sizes.
+    '';
+    homepage = "http://www.wxhexeditor.org/";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ wegank ];
+    mainProgram = "wxHexEditor";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e9c20f5904ff..727a93106b52 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15863,7 +15863,7 @@ with pkgs;
 
   wsjtx = qt5.callPackage ../applications/radio/wsjtx { };
 
-  wxhexeditor = callPackage ../applications/editors/wxhexeditor {
+  wxhexeditor = callPackage ../by-name/wx/wxhexeditor/package.nix {
     inherit (darwin.apple_sdk.frameworks) Cocoa;
     inherit (llvmPackages) openmp;
     wxGTK = wxGTK32;

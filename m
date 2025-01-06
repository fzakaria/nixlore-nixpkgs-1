From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wxGTK31, wxGTK32: move to pkgs/by-name
Date: Mon, 06 Jan 2025 13:13:40 +0000
Message-ID: <371435.patch.ea385c7f9ffa@nixpkgs.nixlore.dev>
In-Reply-To: <371435@nixpkgs.nixlore.dev>
References: <371435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371435/commits/ea385c7f9ffada227c7cef343fa2b1f69ad70e7a
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wx/wxGTK31/package.nix           | 142 ++++++++++++++++
 ...-fix-assertion-using-hide-in-destroy.patch |  43 +++++
 pkgs/by-name/wx/wxGTK32/package.nix           | 157 ++++++++++++++++++
 ...-fix-assertion-using-hide-in-destroy.patch |  43 -----
 .../libraries/wxwidgets/wxGTK31.nix           | 142 ----------------
 .../libraries/wxwidgets/wxGTK32.nix           | 157 ------------------
 pkgs/top-level/all-packages.nix               |   4 +-
 7 files changed, 344 insertions(+), 344 deletions(-)
 create mode 100644 pkgs/by-name/wx/wxGTK31/package.nix
 create mode 100644 pkgs/by-name/wx/wxGTK31/patches/0001-fix-assertion-using-hide-in-destroy.patch
 create mode 100644 pkgs/by-name/wx/wxGTK32/package.nix
 delete mode 100644 pkgs/development/libraries/wxwidgets/patches/0001-fix-assertion-using-hide-in-destroy.patch
 delete mode 100644 pkgs/development/libraries/wxwidgets/wxGTK31.nix
 delete mode 100644 pkgs/development/libraries/wxwidgets/wxGTK32.nix

diff --git a/pkgs/by-name/wx/wxGTK31/package.nix b/pkgs/by-name/wx/wxGTK31/package.nix
new file mode 100644
index 000000000000..0f0595783c3d
--- /dev/null
+++ b/pkgs/by-name/wx/wxGTK31/package.nix
@@ -0,0 +1,142 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  curl,
+  gst_all_1,
+  gtk3,
+  libGL,
+  libGLU,
+  libSM,
+  libXinerama,
+  libXtst,
+  libXxf86vm,
+  pkg-config,
+  xorgproto,
+  compat28 ? false,
+  compat30 ? true,
+  unicode ? true,
+  withCurl ? false,
+  withPrivateFonts ? false,
+  withEGL ? true,
+  withMesa ? !stdenv.hostPlatform.isDarwin,
+  withWebKit ? stdenv.hostPlatform.isDarwin,
+  webkitgtk_4_0,
+  setfile,
+  libpng,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wxwidgets";
+  version = "3.1.7";
+
+  src = fetchFromGitHub {
+    owner = "wxWidgets";
+    repo = "wxWidgets";
+    rev = "v${version}";
+    hash = "sha256-9qYPatpTT28H+fz77o7/Y3YVmiK0OCsiQT5QAYe93M0=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    # https://github.com/wxWidgets/wxWidgets/issues/17942
+    ./patches/0001-fix-assertion-using-hide-in-destroy.patch
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs =
+    [
+      gst_all_1.gst-plugins-base
+      gst_all_1.gstreamer
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      gtk3
+      libSM
+      libXinerama
+      libXtst
+      libXxf86vm
+      xorgproto
+    ]
+    ++ lib.optional withCurl curl
+    ++ lib.optional withMesa libGLU
+    ++ lib.optional (withWebKit && !stdenv.hostPlatform.isDarwin) webkitgtk_4_0
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      setfile
+      libpng
+    ];
+
+  configureFlags =
+    [
+      "--disable-precomp-headers"
+      # This is the default option, but be explicit
+      "--disable-monolithic"
+      "--enable-mediactrl"
+      (if compat28 then "--enable-compat28" else "--disable-compat28")
+      (if compat30 then "--enable-compat30" else "--disable-compat30")
+    ]
+    ++ lib.optional (!withEGL) "--disable-glcanvasegl"
+    ++ lib.optional unicode "--enable-unicode"
+    ++ lib.optional withCurl "--enable-webrequest"
+    ++ lib.optional withPrivateFonts "--enable-privatefonts"
+    ++ lib.optional withMesa "--with-opengl"
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "--with-osx_cocoa"
+      "--with-libiconv"
+    ]
+    ++ lib.optionals withWebKit [
+      "--enable-webview"
+      "--enable-webviewwebkit"
+    ];
+
+  SEARCH_LIB = lib.optionalString (
+    !stdenv.hostPlatform.isDarwin
+  ) "${libGLU.out}/lib ${libGL.out}/lib ";
+
+  preConfigure =
+    ''
+      substituteInPlace configure --replace \
+        'SEARCH_INCLUDE=' 'DUMMY_SEARCH_INCLUDE='
+      substituteInPlace configure --replace \
+        'SEARCH_LIB=' 'DUMMY_SEARCH_LIB='
+      substituteInPlace configure --replace \
+        /usr /no-such-path
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace configure --replace \
+        'ac_cv_prog_SETFILE="/Developer/Tools/SetFile"' \
+        'ac_cv_prog_SETFILE="${setfile}/bin/SetFile"'
+      substituteInPlace configure --replace \
+        "-framework System" "-lSystem"
+    '';
+
+  postInstall = "
+    pushd $out/include
+    ln -s wx-*/* .
+    popd
+  ";
+
+  enableParallelBuilding = true;
+
+  passthru = {
+    inherit compat28 compat30 unicode;
+  };
+
+  meta = with lib; {
+    homepage = "https://www.wxwidgets.org/";
+    description = "Cross-Platform C++ GUI Library";
+    longDescription = ''
+      wxWidgets gives you a single, easy-to-use API for writing GUI applications
+      on multiple platforms that still utilize the native platform's controls
+      and utilities. Link with the appropriate library for your platform and
+      compiler, and your application will adopt the look and feel appropriate to
+      that platform. On top of great GUI functionality, wxWidgets gives you:
+      online help, network programming, streams, clipboard and drag and drop,
+      multithreading, image loading and saving in a variety of popular formats,
+      database support, HTML viewing and printing, and much more.
+    '';
+    license = licenses.wxWindows;
+    maintainers = with maintainers; [ tfmoraes ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/wx/wxGTK31/patches/0001-fix-assertion-using-hide-in-destroy.patch b/pkgs/by-name/wx/wxGTK31/patches/0001-fix-assertion-using-hide-in-destroy.patch
new file mode 100644
index 000000000000..ca9eb8bf612a
--- /dev/null
+++ b/pkgs/by-name/wx/wxGTK31/patches/0001-fix-assertion-using-hide-in-destroy.patch
@@ -0,0 +1,43 @@
+commit 56a60ee50122613d3a356ce74b4bd77b5e7be235
+Author: Tim Kosse <tim.kosse@filezilla-project.org>
+Date:   Sat Aug 26 15:37:30 2017 +0200
+
+    If a wxTopLevelWindow has been instanced, but Create has not been called, calling Destroy on the window results in an assertion in Show(false), at least under wxGTK. Fix this by only hiding a top level window during destruction if it is actually shown.
+
+diff --git a/src/common/toplvcmn.cpp b/src/common/toplvcmn.cpp
+index ef693690c5..8d07812031 100644
+--- a/src/common/toplvcmn.cpp
++++ b/src/common/toplvcmn.cpp
+@@ -122,19 +122,21 @@ bool wxTopLevelWindowBase::Destroy()
+     // any more as no events will be sent to the hidden window and without idle
+     // events we won't prune wxPendingDelete list and the application won't
+     // terminate
+-    for ( wxWindowList::const_iterator i = wxTopLevelWindows.begin(),
+-                                     end = wxTopLevelWindows.end();
+-          i != end;
+-          ++i )
+-    {
+-        wxTopLevelWindow * const win = static_cast<wxTopLevelWindow *>(*i);
+-        if ( win != this && win->IsShown() )
++    if ( IsShown() ) {
++        for ( wxWindowList::const_iterator i = wxTopLevelWindows.begin(),
++                                         end = wxTopLevelWindows.end();
++              i != end;
++              ++i )
+         {
+-            // there remains at least one other visible TLW, we can hide this
+-            // one
+-            Hide();
++            wxTopLevelWindow * const win = static_cast<wxTopLevelWindow *>(*i);
++            if ( win != this && win->IsShown() )
++            {
++                // there remains at least one other visible TLW, we can hide this
++                // one
++                Hide();
+ 
+-            break;
++                break;
++            }
+         }
+     }
+ 
diff --git a/pkgs/by-name/wx/wxGTK32/package.nix b/pkgs/by-name/wx/wxGTK32/package.nix
new file mode 100644
index 000000000000..0ceca1866cc4
--- /dev/null
+++ b/pkgs/by-name/wx/wxGTK32/package.nix
@@ -0,0 +1,157 @@
+{
+  lib,
+  stdenv,
+  curl,
+  expat,
+  fetchFromGitHub,
+  gst_all_1,
+  gtk3,
+  libGL,
+  libGLU,
+  libSM,
+  libXinerama,
+  libXtst,
+  libXxf86vm,
+  libpng,
+  libtiff,
+  libjpeg_turbo,
+  zlib,
+  pcre2,
+  pkg-config,
+  xorgproto,
+  compat28 ? false,
+  compat30 ? true,
+  unicode ? true,
+  withMesa ? !stdenv.hostPlatform.isDarwin,
+  withWebKit ? true,
+  webkitgtk_4_0,
+  setfile,
+}:
+let
+  catch = fetchFromGitHub {
+    owner = "wxWidgets";
+    repo = "Catch";
+    rev = "5f5e4cecd1cafc85e109471356dec29e778d2160";
+    hash = "sha256-fB/E17tiAicAkq88Je/YFYohJ6EHJOO54oQaqiR/OzY=";
+  };
+
+  nanosvg = fetchFromGitHub {
+    owner = "wxWidgets";
+    repo = "nanosvg";
+    rev = "ccdb1995134d340a93fb20e3a3d323ccb3838dd0";
+    hash = "sha256-ymziU0NgGqxPOKHwGm0QyEdK/8jL/QYk5UdIQ3Tn8jw=";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "wxwidgets";
+  version = "3.2.6";
+
+  src = fetchFromGitHub {
+    owner = "wxWidgets";
+    repo = "wxWidgets";
+    rev = "v${version}";
+    hash = "sha256-7dc7NGiKSonFFaWp3UxLYqDc1Cc6no1Eba0QmtzX5mM=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs =
+    [
+      gst_all_1.gst-plugins-base
+      gst_all_1.gstreamer
+      libpng
+      libtiff
+      libjpeg_turbo
+      zlib
+      pcre2
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      curl
+      gtk3
+      libSM
+      libXinerama
+      libXtst
+      libXxf86vm
+      xorgproto
+    ]
+    ++ lib.optional withMesa libGLU
+    ++ lib.optional (withWebKit && stdenv.hostPlatform.isLinux) webkitgtk_4_0
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      expat
+      setfile
+    ];
+
+  configureFlags =
+    [
+      "--disable-precomp-headers"
+      # This is the default option, but be explicit
+      "--disable-monolithic"
+      "--enable-mediactrl"
+      "--with-nanosvg"
+      "--disable-rpath"
+      "--enable-repro-build"
+      "--enable-webrequest"
+      (if compat28 then "--enable-compat28" else "--disable-compat28")
+      (if compat30 then "--enable-compat30" else "--disable-compat30")
+    ]
+    ++ lib.optional unicode "--enable-unicode"
+    ++ lib.optional withMesa "--with-opengl"
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "--with-osx_cocoa"
+      "--with-libiconv"
+      "--with-urlsession" # for wxWebRequest
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      "--with-libcurl" # for wxWebRequest
+    ]
+    ++ lib.optionals withWebKit [
+      "--enable-webview"
+      "--enable-webviewwebkit"
+    ];
+
+  SEARCH_LIB = lib.optionalString (
+    !stdenv.hostPlatform.isDarwin
+  ) "${libGLU.out}/lib ${libGL.out}/lib";
+
+  preConfigure =
+    ''
+      cp -r ${catch}/* 3rdparty/catch/
+      cp -r ${nanosvg}/* 3rdparty/nanosvg/
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace configure \
+        --replace 'ac_cv_prog_SETFILE="/Developer/Tools/SetFile"' 'ac_cv_prog_SETFILE="${setfile}/bin/SetFile"'
+      substituteInPlace configure \
+        --replace "-framework System" "-lSystem"
+    '';
+
+  postInstall = "
+    pushd $out/include
+    ln -s wx-*/* .
+    popd
+  ";
+
+  enableParallelBuilding = true;
+
+  passthru = {
+    inherit compat28 compat30 unicode;
+  };
+
+  meta = with lib; {
+    homepage = "https://www.wxwidgets.org/";
+    description = "Cross-Platform C++ GUI Library";
+    longDescription = ''
+      wxWidgets gives you a single, easy-to-use API for writing GUI applications
+      on multiple platforms that still utilize the native platform's controls
+      and utilities. Link with the appropriate library for your platform and
+      compiler, and your application will adopt the look and feel appropriate to
+      that platform. On top of great GUI functionality, wxWidgets gives you:
+      online help, network programming, streams, clipboard and drag and drop,
+      multithreading, image loading and saving in a variety of popular formats,
+      database support, HTML viewing and printing, and much more.
+    '';
+    license = licenses.wxWindows;
+    maintainers = with maintainers; [ tfmoraes ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/wxwidgets/patches/0001-fix-assertion-using-hide-in-destroy.patch b/pkgs/development/libraries/wxwidgets/patches/0001-fix-assertion-using-hide-in-destroy.patch
deleted file mode 100644
index ca9eb8bf612a..000000000000
--- a/pkgs/development/libraries/wxwidgets/patches/0001-fix-assertion-using-hide-in-destroy.patch
+++ /dev/null
@@ -1,43 +0,0 @@
-commit 56a60ee50122613d3a356ce74b4bd77b5e7be235
-Author: Tim Kosse <tim.kosse@filezilla-project.org>
-Date:   Sat Aug 26 15:37:30 2017 +0200
-
-    If a wxTopLevelWindow has been instanced, but Create has not been called, calling Destroy on the window results in an assertion in Show(false), at least under wxGTK. Fix this by only hiding a top level window during destruction if it is actually shown.
-
-diff --git a/src/common/toplvcmn.cpp b/src/common/toplvcmn.cpp
-index ef693690c5..8d07812031 100644
---- a/src/common/toplvcmn.cpp
-+++ b/src/common/toplvcmn.cpp
-@@ -122,19 +122,21 @@ bool wxTopLevelWindowBase::Destroy()
-     // any more as no events will be sent to the hidden window and without idle
-     // events we won't prune wxPendingDelete list and the application won't
-     // terminate
--    for ( wxWindowList::const_iterator i = wxTopLevelWindows.begin(),
--                                     end = wxTopLevelWindows.end();
--          i != end;
--          ++i )
--    {
--        wxTopLevelWindow * const win = static_cast<wxTopLevelWindow *>(*i);
--        if ( win != this && win->IsShown() )
-+    if ( IsShown() ) {
-+        for ( wxWindowList::const_iterator i = wxTopLevelWindows.begin(),
-+                                         end = wxTopLevelWindows.end();
-+              i != end;
-+              ++i )
-         {
--            // there remains at least one other visible TLW, we can hide this
--            // one
--            Hide();
-+            wxTopLevelWindow * const win = static_cast<wxTopLevelWindow *>(*i);
-+            if ( win != this && win->IsShown() )
-+            {
-+                // there remains at least one other visible TLW, we can hide this
-+                // one
-+                Hide();
- 
--            break;
-+                break;
-+            }
-         }
-     }
- 
diff --git a/pkgs/development/libraries/wxwidgets/wxGTK31.nix b/pkgs/development/libraries/wxwidgets/wxGTK31.nix
deleted file mode 100644
index 0f0595783c3d..000000000000
--- a/pkgs/development/libraries/wxwidgets/wxGTK31.nix
+++ /dev/null
@@ -1,142 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  curl,
-  gst_all_1,
-  gtk3,
-  libGL,
-  libGLU,
-  libSM,
-  libXinerama,
-  libXtst,
-  libXxf86vm,
-  pkg-config,
-  xorgproto,
-  compat28 ? false,
-  compat30 ? true,
-  unicode ? true,
-  withCurl ? false,
-  withPrivateFonts ? false,
-  withEGL ? true,
-  withMesa ? !stdenv.hostPlatform.isDarwin,
-  withWebKit ? stdenv.hostPlatform.isDarwin,
-  webkitgtk_4_0,
-  setfile,
-  libpng,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "wxwidgets";
-  version = "3.1.7";
-
-  src = fetchFromGitHub {
-    owner = "wxWidgets";
-    repo = "wxWidgets";
-    rev = "v${version}";
-    hash = "sha256-9qYPatpTT28H+fz77o7/Y3YVmiK0OCsiQT5QAYe93M0=";
-    fetchSubmodules = true;
-  };
-
-  patches = [
-    # https://github.com/wxWidgets/wxWidgets/issues/17942
-    ./patches/0001-fix-assertion-using-hide-in-destroy.patch
-  ];
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs =
-    [
-      gst_all_1.gst-plugins-base
-      gst_all_1.gstreamer
-    ]
-    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-      gtk3
-      libSM
-      libXinerama
-      libXtst
-      libXxf86vm
-      xorgproto
-    ]
-    ++ lib.optional withCurl curl
-    ++ lib.optional withMesa libGLU
-    ++ lib.optional (withWebKit && !stdenv.hostPlatform.isDarwin) webkitgtk_4_0
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      setfile
-      libpng
-    ];
-
-  configureFlags =
-    [
-      "--disable-precomp-headers"
-      # This is the default option, but be explicit
-      "--disable-monolithic"
-      "--enable-mediactrl"
-      (if compat28 then "--enable-compat28" else "--disable-compat28")
-      (if compat30 then "--enable-compat30" else "--disable-compat30")
-    ]
-    ++ lib.optional (!withEGL) "--disable-glcanvasegl"
-    ++ lib.optional unicode "--enable-unicode"
-    ++ lib.optional withCurl "--enable-webrequest"
-    ++ lib.optional withPrivateFonts "--enable-privatefonts"
-    ++ lib.optional withMesa "--with-opengl"
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      "--with-osx_cocoa"
-      "--with-libiconv"
-    ]
-    ++ lib.optionals withWebKit [
-      "--enable-webview"
-      "--enable-webviewwebkit"
-    ];
-
-  SEARCH_LIB = lib.optionalString (
-    !stdenv.hostPlatform.isDarwin
-  ) "${libGLU.out}/lib ${libGL.out}/lib ";
-
-  preConfigure =
-    ''
-      substituteInPlace configure --replace \
-        'SEARCH_INCLUDE=' 'DUMMY_SEARCH_INCLUDE='
-      substituteInPlace configure --replace \
-        'SEARCH_LIB=' 'DUMMY_SEARCH_LIB='
-      substituteInPlace configure --replace \
-        /usr /no-such-path
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      substituteInPlace configure --replace \
-        'ac_cv_prog_SETFILE="/Developer/Tools/SetFile"' \
-        'ac_cv_prog_SETFILE="${setfile}/bin/SetFile"'
-      substituteInPlace configure --replace \
-        "-framework System" "-lSystem"
-    '';
-
-  postInstall = "
-    pushd $out/include
-    ln -s wx-*/* .
-    popd
-  ";
-
-  enableParallelBuilding = true;
-
-  passthru = {
-    inherit compat28 compat30 unicode;
-  };
-
-  meta = with lib; {
-    homepage = "https://www.wxwidgets.org/";
-    description = "Cross-Platform C++ GUI Library";
-    longDescription = ''
-      wxWidgets gives you a single, easy-to-use API for writing GUI applications
-      on multiple platforms that still utilize the native platform's controls
-      and utilities. Link with the appropriate library for your platform and
-      compiler, and your application will adopt the look and feel appropriate to
-      that platform. On top of great GUI functionality, wxWidgets gives you:
-      online help, network programming, streams, clipboard and drag and drop,
-      multithreading, image loading and saving in a variety of popular formats,
-      database support, HTML viewing and printing, and much more.
-    '';
-    license = licenses.wxWindows;
-    maintainers = with maintainers; [ tfmoraes ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/wxwidgets/wxGTK32.nix b/pkgs/development/libraries/wxwidgets/wxGTK32.nix
deleted file mode 100644
index 0ceca1866cc4..000000000000
--- a/pkgs/development/libraries/wxwidgets/wxGTK32.nix
+++ /dev/null
@@ -1,157 +0,0 @@
-{
-  lib,
-  stdenv,
-  curl,
-  expat,
-  fetchFromGitHub,
-  gst_all_1,
-  gtk3,
-  libGL,
-  libGLU,
-  libSM,
-  libXinerama,
-  libXtst,
-  libXxf86vm,
-  libpng,
-  libtiff,
-  libjpeg_turbo,
-  zlib,
-  pcre2,
-  pkg-config,
-  xorgproto,
-  compat28 ? false,
-  compat30 ? true,
-  unicode ? true,
-  withMesa ? !stdenv.hostPlatform.isDarwin,
-  withWebKit ? true,
-  webkitgtk_4_0,
-  setfile,
-}:
-let
-  catch = fetchFromGitHub {
-    owner = "wxWidgets";
-    repo = "Catch";
-    rev = "5f5e4cecd1cafc85e109471356dec29e778d2160";
-    hash = "sha256-fB/E17tiAicAkq88Je/YFYohJ6EHJOO54oQaqiR/OzY=";
-  };
-
-  nanosvg = fetchFromGitHub {
-    owner = "wxWidgets";
-    repo = "nanosvg";
-    rev = "ccdb1995134d340a93fb20e3a3d323ccb3838dd0";
-    hash = "sha256-ymziU0NgGqxPOKHwGm0QyEdK/8jL/QYk5UdIQ3Tn8jw=";
-  };
-in
-stdenv.mkDerivation rec {
-  pname = "wxwidgets";
-  version = "3.2.6";
-
-  src = fetchFromGitHub {
-    owner = "wxWidgets";
-    repo = "wxWidgets";
-    rev = "v${version}";
-    hash = "sha256-7dc7NGiKSonFFaWp3UxLYqDc1Cc6no1Eba0QmtzX5mM=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs =
-    [
-      gst_all_1.gst-plugins-base
-      gst_all_1.gstreamer
-      libpng
-      libtiff
-      libjpeg_turbo
-      zlib
-      pcre2
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      curl
-      gtk3
-      libSM
-      libXinerama
-      libXtst
-      libXxf86vm
-      xorgproto
-    ]
-    ++ lib.optional withMesa libGLU
-    ++ lib.optional (withWebKit && stdenv.hostPlatform.isLinux) webkitgtk_4_0
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      expat
-      setfile
-    ];
-
-  configureFlags =
-    [
-      "--disable-precomp-headers"
-      # This is the default option, but be explicit
-      "--disable-monolithic"
-      "--enable-mediactrl"
-      "--with-nanosvg"
-      "--disable-rpath"
-      "--enable-repro-build"
-      "--enable-webrequest"
-      (if compat28 then "--enable-compat28" else "--disable-compat28")
-      (if compat30 then "--enable-compat30" else "--disable-compat30")
-    ]
-    ++ lib.optional unicode "--enable-unicode"
-    ++ lib.optional withMesa "--with-opengl"
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      "--with-osx_cocoa"
-      "--with-libiconv"
-      "--with-urlsession" # for wxWebRequest
-    ]
-    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-      "--with-libcurl" # for wxWebRequest
-    ]
-    ++ lib.optionals withWebKit [
-      "--enable-webview"
-      "--enable-webviewwebkit"
-    ];
-
-  SEARCH_LIB = lib.optionalString (
-    !stdenv.hostPlatform.isDarwin
-  ) "${libGLU.out}/lib ${libGL.out}/lib";
-
-  preConfigure =
-    ''
-      cp -r ${catch}/* 3rdparty/catch/
-      cp -r ${nanosvg}/* 3rdparty/nanosvg/
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      substituteInPlace configure \
-        --replace 'ac_cv_prog_SETFILE="/Developer/Tools/SetFile"' 'ac_cv_prog_SETFILE="${setfile}/bin/SetFile"'
-      substituteInPlace configure \
-        --replace "-framework System" "-lSystem"
-    '';
-
-  postInstall = "
-    pushd $out/include
-    ln -s wx-*/* .
-    popd
-  ";
-
-  enableParallelBuilding = true;
-
-  passthru = {
-    inherit compat28 compat30 unicode;
-  };
-
-  meta = with lib; {
-    homepage = "https://www.wxwidgets.org/";
-    description = "Cross-Platform C++ GUI Library";
-    longDescription = ''
-      wxWidgets gives you a single, easy-to-use API for writing GUI applications
-      on multiple platforms that still utilize the native platform's controls
-      and utilities. Link with the appropriate library for your platform and
-      compiler, and your application will adopt the look and feel appropriate to
-      that platform. On top of great GUI functionality, wxWidgets gives you:
-      online help, network programming, streams, clipboard and drag and drop,
-      multithreading, image loading and saving in a variety of popular formats,
-      database support, HTML viewing and printing, and much more.
-    '';
-    license = licenses.wxWindows;
-    maintainers = with maintainers; [ tfmoraes ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0be8e747eaed..59afa019e31c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10916,11 +10916,11 @@ with pkgs;
   inherit (libsForQt5.callPackage ../development/libraries/wt { })
     wt4;
 
-  wxGTK31 = callPackage ../development/libraries/wxwidgets/wxGTK31.nix {
+  wxGTK31 = callPackage ../by-name/wx/wxGTK31/package.nix {
     inherit (darwin.stubs) setfile;
   };
 
-  wxGTK32 = callPackage ../development/libraries/wxwidgets/wxGTK32.nix {
+  wxGTK32 = callPackage ../by-name/wx/wxGTK32/package.nix {
     inherit (darwin.stubs) setfile;
   };
 

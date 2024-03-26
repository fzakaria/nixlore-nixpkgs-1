From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] apvlv: move to pkgs/by-name
Date: Tue, 26 Mar 2024 16:11:45 +0000
Message-ID: <299239.patch.bc2e4a537e01@nixpkgs.nixlore.dev>
In-Reply-To: <299239@nixpkgs.nixlore.dev>
References: <299239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299239/commits/bc2e4a537e0160fbf591aefb6c70d363f926147b
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/apvlv/default.nix | 113 -----------------------
 pkgs/by-name/ap/apvlv/package.nix        | 113 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |   2 -
 3 files changed, 113 insertions(+), 115 deletions(-)
 delete mode 100644 pkgs/applications/misc/apvlv/default.nix
 create mode 100644 pkgs/by-name/ap/apvlv/package.nix

diff --git a/pkgs/applications/misc/apvlv/default.nix b/pkgs/applications/misc/apvlv/default.nix
deleted file mode 100644
index 577176932351..000000000000
--- a/pkgs/applications/misc/apvlv/default.nix
+++ /dev/null
@@ -1,113 +0,0 @@
-{
-  cmake,
-  copyDesktopItems,
-  ebook_tools,
-  fetchFromGitHub,
-  freetype,
-  ghostscript,
-  gtk3,
-  installShellFiles,
-  lib,
-  libepoxy,
-  libpthreadstubs,
-  libXdmcp,
-  libxkbcommon,
-  libxml2,
-  libxshmfence,
-  man,
-  nix-update-script,
-  pcre,
-  pkg-config,
-  poppler,
-  stdenv,
-  testers,
-  webkitgtk,
-  wrapGAppsHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "apvlv";
-
-  # If you change the version, please also update src.rev accordingly
-  version = "0.5.0";
-
-  src = fetchFromGitHub {
-    owner = "naihe2010";
-    repo = "apvlv";
-    rev = "refs/tags/v0.5.0-final";
-    hash = "sha256-5Wbv3dXieymhhPmEKQu8X/38WsDA1T/IBPoMXdpzcaA=";
-  };
-
-  env.NIX_CFLAGS_COMPILE = "-I${poppler.dev}/include/poppler";
-
-  nativeBuildInputs = [
-    cmake
-    copyDesktopItems
-    ghostscript
-    installShellFiles
-    man
-    pkg-config
-    wrapGAppsHook
-  ];
-
-  buildInputs = [
-    ebook_tools
-    freetype
-    gtk3
-    libepoxy
-    libpthreadstubs
-    libXdmcp
-    libxkbcommon
-    libxml2
-    libxshmfence # otherwise warnings in compilation
-    pcre
-    poppler
-    webkitgtk
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    # binary
-    mkdir -p $out/bin
-    cp src/apvlv $out/bin/apvlv
-
-    # displays pdfStartup.pdf as default pdf entry
-    mkdir -p $out/share/doc/apvlv/
-    cp ../Startup.pdf $out/share/doc/apvlv/Startup.pdf
-    cp ../main_menubar.glade $out/share/doc/apvlv/main_menubar.glade
-
-    mkdir -p $out/etc
-    cp ../apvlvrc.example $out/etc/apvlvrc
-
-    installManPage ../apvlv.1
-
-    runHook postInstall
-  '';
-
-  desktopItems = [
-    "../apvlv.desktop"
-  ];
-
-  passthru = {
-    tests.version = testers.testVersion {
-      command = "${lib.getExe finalAttrs.finalPackage} -v";
-      package = finalAttrs.finalPackage;
-      version = "${finalAttrs.version}-rel";
-    };
-  };
-
-  meta = {
-    changelog = "https://github.com/naihe2010/apvlv/blob/v${finalAttrs.version}/NEWS";
-    description = "PDF viewer with Vim-like behaviour";
-    homepage = "https://naihe2010.github.io/apvlv/";
-    license = lib.licenses.lgpl2;
-    longDescription = ''
-      apvlv is a PDF/DJVU/UMD/TXT Viewer Under Linux/WIN32
-      with Vim-like behaviour.
-    '';
-    mainProgram = "apvlv";
-    maintainers = with lib.maintainers; [ ardumont anthonyroussel ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/ap/apvlv/package.nix b/pkgs/by-name/ap/apvlv/package.nix
new file mode 100644
index 000000000000..577176932351
--- /dev/null
+++ b/pkgs/by-name/ap/apvlv/package.nix
@@ -0,0 +1,113 @@
+{
+  cmake,
+  copyDesktopItems,
+  ebook_tools,
+  fetchFromGitHub,
+  freetype,
+  ghostscript,
+  gtk3,
+  installShellFiles,
+  lib,
+  libepoxy,
+  libpthreadstubs,
+  libXdmcp,
+  libxkbcommon,
+  libxml2,
+  libxshmfence,
+  man,
+  nix-update-script,
+  pcre,
+  pkg-config,
+  poppler,
+  stdenv,
+  testers,
+  webkitgtk,
+  wrapGAppsHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "apvlv";
+
+  # If you change the version, please also update src.rev accordingly
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "naihe2010";
+    repo = "apvlv";
+    rev = "refs/tags/v0.5.0-final";
+    hash = "sha256-5Wbv3dXieymhhPmEKQu8X/38WsDA1T/IBPoMXdpzcaA=";
+  };
+
+  env.NIX_CFLAGS_COMPILE = "-I${poppler.dev}/include/poppler";
+
+  nativeBuildInputs = [
+    cmake
+    copyDesktopItems
+    ghostscript
+    installShellFiles
+    man
+    pkg-config
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    ebook_tools
+    freetype
+    gtk3
+    libepoxy
+    libpthreadstubs
+    libXdmcp
+    libxkbcommon
+    libxml2
+    libxshmfence # otherwise warnings in compilation
+    pcre
+    poppler
+    webkitgtk
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    # binary
+    mkdir -p $out/bin
+    cp src/apvlv $out/bin/apvlv
+
+    # displays pdfStartup.pdf as default pdf entry
+    mkdir -p $out/share/doc/apvlv/
+    cp ../Startup.pdf $out/share/doc/apvlv/Startup.pdf
+    cp ../main_menubar.glade $out/share/doc/apvlv/main_menubar.glade
+
+    mkdir -p $out/etc
+    cp ../apvlvrc.example $out/etc/apvlvrc
+
+    installManPage ../apvlv.1
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    "../apvlv.desktop"
+  ];
+
+  passthru = {
+    tests.version = testers.testVersion {
+      command = "${lib.getExe finalAttrs.finalPackage} -v";
+      package = finalAttrs.finalPackage;
+      version = "${finalAttrs.version}-rel";
+    };
+  };
+
+  meta = {
+    changelog = "https://github.com/naihe2010/apvlv/blob/v${finalAttrs.version}/NEWS";
+    description = "PDF viewer with Vim-like behaviour";
+    homepage = "https://naihe2010.github.io/apvlv/";
+    license = lib.licenses.lgpl2;
+    longDescription = ''
+      apvlv is a PDF/DJVU/UMD/TXT Viewer Under Linux/WIN32
+      with Vim-like behaviour.
+    '';
+    mainProgram = "apvlv";
+    maintainers = with lib.maintainers; [ ardumont anthonyroussel ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 24c64d4e9287..131be81aa2e1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36028,8 +36028,6 @@ with pkgs;
     lua = lua5_3;
   };
 
-  apvlv = callPackage ../applications/misc/apvlv { };
-
   xpdf = libsForQt5.callPackage ../applications/misc/xpdf {
     stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;
   };

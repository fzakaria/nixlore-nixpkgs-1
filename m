From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libsForQt5.neochat: drop
Date: Fri, 04 Jul 2025 21:41:31 +0000
Message-ID: <422533.patch.4e61a6d1253e@nixpkgs.nixlore.dev>
In-Reply-To: <422533@nixpkgs.nixlore.dev>
References: <422533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422533/commits/4e61a6d1253ea83b3f84ccd44741a26e818b3e6a
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

neochat depended on the deprecated libsForQt5.libquotient library.
libquotient removed qt5 support upstream in https://github.com/quotient-im/libQuotient/pull/709.
---
 pkgs/applications/kde/default.nix        |  1 -
 pkgs/applications/kde/neochat.nix        | 77 ------------------------
 pkgs/applications/kde/srcs.nix           |  8 ---
 pkgs/applications/plasma-mobile/srcs.nix |  8 ---
 pkgs/top-level/aliases.nix               |  1 +
 5 files changed, 1 insertion(+), 94 deletions(-)
 delete mode 100644 pkgs/applications/kde/neochat.nix

diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index 6daf57588163..8b1896993d3a 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -272,7 +272,6 @@ let
       krecorder = callPackage ./krecorder.nix { };
       ktrip = callPackage ./ktrip.nix { };
       kweather = callPackage ./kweather.nix { };
-      neochat = callPackage ./neochat.nix { };
       plasmatube = callPackage ./plasmatube { };
       qmlkonsole = callPackage ./qmlkonsole.nix { };
       telly-skout = callPackage ./telly-skout.nix { };
diff --git a/pkgs/applications/kde/neochat.nix b/pkgs/applications/kde/neochat.nix
deleted file mode 100644
index 8f2601930d7f..000000000000
--- a/pkgs/applications/kde/neochat.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  mkDerivation,
-  lib,
-
-  cmake,
-  extra-cmake-modules,
-  pkg-config,
-  wrapQtAppsHook,
-
-  cmark,
-  kconfig,
-  kdbusaddons,
-  ki18n,
-  kio,
-  kirigami-addons,
-  kirigami2,
-  kitemmodels,
-  knotifications,
-  kquickcharts,
-  kquickimageedit,
-  libpulseaudio,
-  libquotient,
-  libsecret,
-  olm,
-  qcoro,
-  qqc2-desktop-style,
-  qtgraphicaleffects,
-  qtlocation,
-  qtmultimedia,
-  qtquickcontrols2,
-  sonnet,
-}:
-
-mkDerivation {
-  pname = "neochat";
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    cmark
-    kconfig
-    kdbusaddons
-    kio
-    ki18n
-    kirigami-addons
-    kirigami2
-    kitemmodels
-    knotifications
-    kquickcharts
-    kquickimageedit
-    libpulseaudio
-    libquotient
-    libsecret
-    olm
-    qcoro
-    qtgraphicaleffects
-    qtlocation
-    qtmultimedia
-    qtquickcontrols2
-    qqc2-desktop-style
-    sonnet
-  ];
-
-  meta = with lib; {
-    description = "Client for matrix, the decentralized communication protocol";
-    mainProgram = "neochat";
-    homepage = "https://apps.kde.org/en/neochat";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ peterhoeg ];
-    platforms = with platforms; linux;
-  };
-}
diff --git a/pkgs/applications/kde/srcs.nix b/pkgs/applications/kde/srcs.nix
index af83cc951be8..073d8810c7a4 100644
--- a/pkgs/applications/kde/srcs.nix
+++ b/pkgs/applications/kde/srcs.nix
@@ -1747,14 +1747,6 @@
       name = "minuet-23.08.5.tar.xz";
     };
   };
-  neochat = {
-    version = "23.08.5";
-    src = fetchurl {
-      url = "${mirror}/stable/release-service/23.08.5/src/neochat-23.08.5.tar.xz";
-      sha256 = "0cj6j08g5ng1vifpb49rks9kp4mfb3h466n6afw9dk0xxgccc06k";
-      name = "neochat-23.08.5.tar.xz";
-    };
-  };
   okular = {
     version = "23.08.5";
     src = fetchurl {
diff --git a/pkgs/applications/plasma-mobile/srcs.nix b/pkgs/applications/plasma-mobile/srcs.nix
index 42e0612cf8cb..1167bc231a3f 100644
--- a/pkgs/applications/plasma-mobile/srcs.nix
+++ b/pkgs/applications/plasma-mobile/srcs.nix
@@ -115,14 +115,6 @@
       name = "kweather-23.01.0.tar.xz";
     };
   };
-  neochat = {
-    version = "23.01.0";
-    src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/23.01.0/neochat-23.01.0.tar.xz";
-      sha256 = "0pkas8whwy1ih4sx9vaa7k55iiiy955dh4d53i4l1d0sjdf8pysd";
-      name = "neochat-23.01.0.tar.xz";
-    };
-  };
   plasma-dialer = {
     version = "23.01.0";
     src = fetchurl {
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c4b893beb38a..5d59ab6d567a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -186,6 +186,7 @@ let
 
     inherit (libsForQt5)
       sddm
+      neochat # added 2025-07-04
       ;
   };
 

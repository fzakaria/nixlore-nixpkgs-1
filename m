From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rssguard: add darwin platform
Date: Thu, 02 Jan 2025 21:55:09 +0000
Message-ID: <370389.patch.2ac34adb5dc3@nixpkgs.nixlore.dev>
In-Reply-To: <370389@nixpkgs.nixlore.dev>
References: <370389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370389/commits/2ac34adb5dc35edf788297cd796bd85a4c018341
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../feedreaders/rssguard/darwin.nix           | 38 ++++++++++++++++
 .../feedreaders/rssguard/default.nix          | 44 ++++++-------------
 .../networking/feedreaders/rssguard/linux.nix | 36 +++++++++++++++
 3 files changed, 88 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/applications/networking/feedreaders/rssguard/darwin.nix
 create mode 100644 pkgs/applications/networking/feedreaders/rssguard/linux.nix

diff --git a/pkgs/applications/networking/feedreaders/rssguard/darwin.nix b/pkgs/applications/networking/feedreaders/rssguard/darwin.nix
new file mode 100644
index 000000000000..5791d0eed990
--- /dev/null
+++ b/pkgs/applications/networking/feedreaders/rssguard/darwin.nix
@@ -0,0 +1,38 @@
+{
+  pname,
+  version,
+  meta,
+  stdenv,
+  fetchurl,
+  undmg,
+}:
+
+stdenv.mkDerivation rec {
+  inherit
+    pname
+    version
+    meta
+    ;
+
+  gitSha = "3dde4064f";
+  src = fetchurl {
+    url = "https://github.com/martinrotter/rssguard/releases/download/${version}/rssguard-${version}-${gitSha}-mac64.dmg";
+    hash = "sha256-0mizWy1mzpbH5lRCRni34WQNqGu/J7XUYv6P5MbRiIw=";
+  };
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ undmg ];
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true; # breaks notarization
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r 'RSS Guard.app' $out/Applications
+
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/applications/networking/feedreaders/rssguard/default.nix b/pkgs/applications/networking/feedreaders/rssguard/default.nix
index f12635ae8592..7daae5fe299d 100644
--- a/pkgs/applications/networking/feedreaders/rssguard/default.nix
+++ b/pkgs/applications/networking/feedreaders/rssguard/default.nix
@@ -1,39 +1,13 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  cmake,
-  kdePackages,
-  wrapGAppsHook4,
+  callPackage,
 }:
 
-stdenv.mkDerivation rec {
+let
   pname = "rssguard";
   version = "4.8.1";
 
-  src = fetchFromGitHub {
-    owner = "martinrotter";
-    repo = pname;
-    rev = "refs/tags/${version}";
-    sha256 = "sha256-qWxcjGl4EaLXZ0q6RVy+IKyBcqlx/yYojlGivSXy5Io=";
-  };
-
-  buildInputs = [
-    kdePackages.qtwebengine
-    kdePackages.qttools
-    kdePackages.mpvqt
-    kdePackages.full
-  ];
-  nativeBuildInputs = [
-    cmake
-    wrapGAppsHook4
-    kdePackages.wrapQtAppsHook
-  ];
-  cmakeFlags = [
-    "-DCMAKE_BUILD_TYPE=\"Release\""
-  ];
-  # qmakeFlags = [ "CONFIG+=release" ];
-
   meta = with lib; {
     description = "Simple RSS/Atom feed reader with online synchronization";
     mainProgram = "rssguard";
@@ -45,10 +19,20 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/martinrotter/rssguard";
     changelog = "https://github.com/martinrotter/rssguard/releases/tag/${version}";
     license = licenses.gpl3Plus;
-    platforms = platforms.linux;
+    platforms = platforms.darwin ++ platforms.linux;
     maintainers = with maintainers; [
       jluttine
       tebriel
     ];
   };
-}
+in
+if stdenv.hostPlatform.isDarwin then
+  callPackage ./darwin.nix {
+    inherit
+      pname
+      version
+      meta
+      ;
+  }
+else
+  callPackage ./linux.nix { inherit pname version meta; }
diff --git a/pkgs/applications/networking/feedreaders/rssguard/linux.nix b/pkgs/applications/networking/feedreaders/rssguard/linux.nix
new file mode 100644
index 000000000000..acdea69166a3
--- /dev/null
+++ b/pkgs/applications/networking/feedreaders/rssguard/linux.nix
@@ -0,0 +1,36 @@
+{
+  pname,
+  version,
+  meta,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  kdePackages,
+  wrapGAppsHook4,
+}:
+
+stdenv.mkDerivation rec {
+  inherit pname version meta;
+
+  src = fetchFromGitHub {
+    owner = "martinrotter";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-qWxcjGl4EaLXZ0q6RVy+IKyBcqlx/yYojlGivSXy5Io=";
+  };
+
+  buildInputs = [
+    kdePackages.qtwebengine
+    kdePackages.qttools
+    kdePackages.mpvqt
+    kdePackages.full
+  ];
+  nativeBuildInputs = [
+    cmake
+    wrapGAppsHook4
+    kdePackages.wrapQtAppsHook
+  ];
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=\"Release\""
+  ];
+}

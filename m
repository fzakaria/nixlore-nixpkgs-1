From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kcollectd: migrate to by-name
Date: Tue, 15 Jul 2025 19:40:20 +0000
Message-ID: <425546.patch.beeaae4d2058@nixpkgs.nixlore.dev>
In-Reply-To: <425546@nixpkgs.nixlore.dev>
References: <425546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425546/commits/beeaae4d20587aa6dbf246d390d8f7b8f3daf304
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kcollectd: treefmt
---
 pkgs/by-name/kc/kcollectd/package.nix | 60 +++++++++++++++++++++++++
 pkgs/tools/misc/kcollectd/default.nix | 64 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 -
 3 files changed, 60 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/kc/kcollectd/package.nix
 delete mode 100644 pkgs/tools/misc/kcollectd/default.nix

diff --git a/pkgs/by-name/kc/kcollectd/package.nix b/pkgs/by-name/kc/kcollectd/package.nix
new file mode 100644
index 000000000000..edcfc716e802
--- /dev/null
+++ b/pkgs/by-name/kc/kcollectd/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  fetchFromGitLab,
+  stdenv,
+  cmake,
+  boost,
+  shared-mime-info,
+  rrdtool,
+  kdePackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kcollectd";
+  version = "0.12.2";
+  src = fetchFromGitLab {
+    owner = "aerusso";
+    repo = "kcollectd";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-35zb5Kx0tRP5l0hILdomCu2YSQfng02mbyyAClm4uZs=";
+  };
+
+  postPatch = lib.optional (!lib.versionOlder rrdtool.version "1.9.0") ''
+    substituteInPlace kcollectd/rrd_interface.cc --replace-fail 'char *arg[] =' 'const char *arg[] ='
+  '';
+
+  nativeBuildInputs =
+    [
+      shared-mime-info
+      cmake
+    ]
+    ++ (with kdePackages; [
+      wrapQtAppsHook
+      extra-cmake-modules
+    ]);
+
+  buildInputs =
+    [
+      boost
+      rrdtool
+    ]
+    ++ (with kdePackages; [
+      qtbase
+      kconfig
+      kio
+      kxmlgui
+      kiconthemes
+      ki18n
+      kguiaddons
+      breeze-icons
+    ]);
+
+  meta = with lib; {
+    description = "Graphical frontend to collectd";
+    homepage = "https://www.antonioerusso.com/projects/kcollectd/";
+    maintainers = [ maintainers.symphorien ];
+    license = [ lib.licenses.gpl3Plus ];
+    platforms = lib.platforms.linux;
+    mainProgram = "kcollectd";
+  };
+})
diff --git a/pkgs/tools/misc/kcollectd/default.nix b/pkgs/tools/misc/kcollectd/default.nix
deleted file mode 100644
index a730185d2e4d..000000000000
--- a/pkgs/tools/misc/kcollectd/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  fetchFromGitLab,
-  stdenv,
-  wrapQtAppsHook,
-  qtbase,
-  cmake,
-  kconfig,
-  kio,
-  kiconthemes,
-  kxmlgui,
-  ki18n,
-  kguiaddons,
-  extra-cmake-modules,
-  boost,
-  shared-mime-info,
-  rrdtool,
-  breeze-icons,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "kcollectd";
-  version = "0.12.2";
-  src = fetchFromGitLab {
-    owner = "aerusso";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-35zb5Kx0tRP5l0hILdomCu2YSQfng02mbyyAClm4uZs=";
-  };
-
-  postPatch = lib.optional (!lib.versionOlder rrdtool.version "1.9.0") ''
-    substituteInPlace kcollectd/rrd_interface.cc --replace-fail 'char *arg[] =' 'const char *arg[] ='
-  '';
-
-  nativeBuildInputs = [
-    wrapQtAppsHook
-    cmake
-    extra-cmake-modules
-    shared-mime-info
-  ];
-
-  buildInputs = [
-    qtbase
-    kconfig
-    kio
-    kxmlgui
-    kiconthemes
-    ki18n
-    kguiaddons
-    boost
-    rrdtool
-    # otherwise some buttons are blank
-    breeze-icons
-  ];
-
-  meta = with lib; {
-    description = "Graphical frontend to collectd";
-    homepage = "https://www.antonioerusso.com/projects/kcollectd/";
-    maintainers = [ maintainers.symphorien ];
-    license = [ lib.licenses.gpl3Plus ];
-    platforms = lib.platforms.linux;
-    mainProgram = "kcollectd";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b9b1e511533c..2ba325d0030a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3580,8 +3580,6 @@ with pkgs;
 
   node2nix = nodePackages.node2nix;
 
-  kcollectd = kdePackages.callPackage ../tools/misc/kcollectd { };
-
   ktailctl = kdePackages.callPackage ../applications/networking/ktailctl { };
 
   ldapdomaindump = with python3Packages; toPythonApplication ldapdomaindump;

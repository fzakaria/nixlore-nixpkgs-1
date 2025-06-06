From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kaidan: move to by-name
Date: Fri, 06 Jun 2025 07:26:22 +0000
Message-ID: <414446.patch.ee862a54b7ad@nixpkgs.nixlore.dev>
In-Reply-To: <414446@nixpkgs.nixlore.dev>
References: <414446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414446/commits/ee862a54b7ad53c1a0b797c4e01f9b933c228919
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/kaidan/default.nix     | 91 -------------------
 pkgs/by-name/ka/kaidan/package.nix            | 79 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 79 insertions(+), 93 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/kaidan/default.nix
 create mode 100644 pkgs/by-name/ka/kaidan/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/kaidan/default.nix b/pkgs/applications/networking/instant-messengers/kaidan/default.nix
deleted file mode 100644
index 319ab8a94626..000000000000
--- a/pkgs/applications/networking/instant-messengers/kaidan/default.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  cmake,
-  extra-cmake-modules,
-  pkg-config,
-  wrapQtAppsHook,
-  qtbase,
-  qttools,
-  qtmultimedia,
-  qtlocation,
-  qqc2-desktop-style,
-  kirigami-addons,
-  kirigami,
-  kio,
-  knotifications,
-  kquickimageedit,
-  zxing-cpp,
-  qxmpp,
-  sonnet,
-  gst_all_1,
-  prison,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "kaidan";
-  version = "0.11.0";
-
-  src = fetchFromGitLab {
-    domain = "invent.kde.org";
-    owner = "network";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-8pC4vINeKSYY+LlVgCXUtBq9UjraPdTikBOwLBLeQ3Y=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = with gst_all_1; [
-    qtbase
-    qttools
-    qtmultimedia
-    qtlocation
-    qqc2-desktop-style
-    kirigami-addons
-    kirigami
-    kio
-    knotifications
-    kquickimageedit
-    zxing-cpp
-    qxmpp
-    sonnet
-    gstreamer
-    gst-plugins-bad
-    gst-plugins-base
-    (gst-plugins-good.override { qt6Support = true; })
-    prison
-  ];
-  postInstall = ''
-    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
-  '';
-
-  meta = with lib; {
-    description = "User-friendly and modern chat app, using XMPP";
-    mainProgram = "kaidan";
-    longDescription = ''
-      Kaidan is a user-friendly and modern chat app for every device. It uses
-      the open communication protocol XMPP (Jabber). Unlike other chat apps,
-      you are not dependent on one specific service provider.
-
-      Kaidan does not have all basic features yet and has still some
-      stability issues. Current features include audio messages, video
-      messages, and file sharing.
-    '';
-    homepage = "https://www.kaidan.im";
-    license = with licenses; [
-      gpl3Plus
-      mit
-      asl20
-      cc-by-sa-40
-    ];
-    maintainers = with maintainers; [ astro ];
-    platforms = with platforms; linux;
-  };
-}
diff --git a/pkgs/by-name/ka/kaidan/package.nix b/pkgs/by-name/ka/kaidan/package.nix
new file mode 100644
index 000000000000..7c911ff81376
--- /dev/null
+++ b/pkgs/by-name/ka/kaidan/package.nix
@@ -0,0 +1,79 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  cmake,
+  extra-cmake-modules,
+  pkg-config,
+  kdePackages,
+  zxing-cpp,
+  qxmpp,
+  gst_all_1,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "kaidan";
+  version = "0.11.0";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "network";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-8pC4vINeKSYY+LlVgCXUtBq9UjraPdTikBOwLBLeQ3Y=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    pkg-config
+    kdePackages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    kdePackages.kio
+    kdePackages.kirigami
+    kdePackages.kirigami-addons
+    kdePackages.knotifications
+    kdePackages.kquickimageedit
+    kdePackages.prison
+    kdePackages.qtbase
+    kdePackages.qttools
+    kdePackages.qtmultimedia
+    kdePackages.qtlocation
+    kdePackages.qqc2-desktop-style
+    kdePackages.sonnet
+    zxing-cpp
+    qxmpp
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-base
+    (gst_all_1.gst-plugins-good.override { qt6Support = true; })
+  ];
+  postInstall = ''
+    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
+  '';
+
+  meta = with lib; {
+    description = "User-friendly and modern chat app, using XMPP";
+    mainProgram = "kaidan";
+    longDescription = ''
+      Kaidan is a user-friendly and modern chat app for every device. It uses
+      the open communication protocol XMPP (Jabber). Unlike other chat apps,
+      you are not dependent on one specific service provider.
+
+      Kaidan does not have all basic features yet and has still some
+      stability issues. Current features include audio messages, video
+      messages, and file sharing.
+    '';
+    homepage = "https://www.kaidan.im";
+    license = with licenses; [
+      gpl3Plus
+      mit
+      asl20
+      cc-by-sa-40
+    ];
+    maintainers = with maintainers; [ astro ];
+    platforms = with platforms; linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 339dc8a399fe..f6a129323524 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12979,8 +12979,6 @@ with pkgs;
 
   kbibtex = libsForQt5.callPackage ../applications/office/kbibtex { };
 
-  kaidan = kdePackages.callPackage ../applications/networking/instant-messengers/kaidan { };
-
   kexi = libsForQt5.callPackage ../applications/office/kexi { };
 
   kgraphviewer = callPackage ../applications/graphics/kgraphviewer { };

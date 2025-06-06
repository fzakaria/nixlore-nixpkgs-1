From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] qxmpp: move to by-name
Date: Fri, 06 Jun 2025 07:41:37 +0000
Message-ID: <414449.patch.c20742614c34@nixpkgs.nixlore.dev>
In-Reply-To: <414449@nixpkgs.nixlore.dev>
References: <414449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414449/commits/c20742614c340fe1f2e39152521a969335652176
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qx/qxmpp/package.nix            | 67 +++++++++++++++++++
 pkgs/development/libraries/qxmpp/default.nix | 69 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 67 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/by-name/qx/qxmpp/package.nix
 delete mode 100644 pkgs/development/libraries/qxmpp/default.nix

diff --git a/pkgs/by-name/qx/qxmpp/package.nix b/pkgs/by-name/qx/qxmpp/package.nix
new file mode 100644
index 000000000000..beb89bf5b35b
--- /dev/null
+++ b/pkgs/by-name/qx/qxmpp/package.nix
@@ -0,0 +1,67 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  kdePackages,
+  withGstreamer ? true,
+  gst_all_1,
+  withOmemo ? true,
+  libomemo-c,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "qxmpp";
+  version = "1.10.2";
+
+  src = fetchFromGitHub {
+    owner = "qxmpp-project";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-M3F4tNIO3RvDxk/lce8/J6kmQtnsGLILQ15uEzgyfds=";
+  };
+
+  nativeBuildInputs =
+    [
+      cmake
+      kdePackages.wrapQtAppsNoGuiHook
+    ]
+    ++ lib.optionals (withGstreamer || withOmemo) [
+      pkg-config
+    ];
+  buildInputs =
+    lib.optionals withGstreamer (
+      with gst_all_1;
+      [
+        gstreamer
+        gst-plugins-bad
+        gst-plugins-base
+        gst-plugins-good
+      ]
+    )
+    ++ lib.optionals withOmemo [
+      kdePackages.qtbase
+      kdePackages.qca
+      libomemo-c
+    ];
+  cmakeFlags =
+    [
+      "-DBUILD_EXAMPLES=false"
+      "-DBUILD_TESTS=false"
+    ]
+    ++ lib.optionals withGstreamer [
+      "-DWITH_GSTREAMER=ON"
+    ]
+    ++ lib.optionals withOmemo [
+      "-DBUILD_OMEMO=ON"
+    ];
+
+  meta = with lib; {
+    description = "Cross-platform C++ XMPP client and server library";
+    homepage = "https://github.com/qxmpp-project/qxmpp";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ astro ];
+    platforms = with platforms; linux;
+  };
+}
diff --git a/pkgs/development/libraries/qxmpp/default.nix b/pkgs/development/libraries/qxmpp/default.nix
deleted file mode 100644
index 3fe969629394..000000000000
--- a/pkgs/development/libraries/qxmpp/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  wrapQtAppsNoGuiHook,
-  qtbase,
-  qca,
-  withGstreamer ? true,
-  gst_all_1,
-  withOmemo ? true,
-  libomemo-c,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "qxmpp";
-  version = "1.10.2";
-
-  src = fetchFromGitHub {
-    owner = "qxmpp-project";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-M3F4tNIO3RvDxk/lce8/J6kmQtnsGLILQ15uEzgyfds=";
-  };
-
-  nativeBuildInputs =
-    [
-      cmake
-      wrapQtAppsNoGuiHook
-    ]
-    ++ lib.optionals (withGstreamer || withOmemo) [
-      pkg-config
-    ];
-  buildInputs =
-    lib.optionals withGstreamer (
-      with gst_all_1;
-      [
-        gstreamer
-        gst-plugins-bad
-        gst-plugins-base
-        gst-plugins-good
-      ]
-    )
-    ++ lib.optionals withOmemo [
-      qtbase
-      qca
-      libomemo-c
-    ];
-  cmakeFlags =
-    [
-      "-DBUILD_EXAMPLES=false"
-      "-DBUILD_TESTS=false"
-    ]
-    ++ lib.optionals withGstreamer [
-      "-DWITH_GSTREAMER=ON"
-    ]
-    ++ lib.optionals withOmemo [
-      "-DBUILD_OMEMO=ON"
-    ];
-
-  meta = with lib; {
-    description = "Cross-platform C++ XMPP client and server library";
-    homepage = "https://github.com/qxmpp-project/qxmpp";
-    license = licenses.lgpl21Plus;
-    maintainers = with maintainers; [ astro ];
-    platforms = with platforms; linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 339dc8a399fe..3c933c33ed6a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8327,8 +8327,6 @@ with pkgs;
     }
   );
 
-  qxmpp = qt6Packages.callPackage ../development/libraries/qxmpp { };
-
   gnutls = callPackage ../development/libraries/gnutls {
     util-linux = util-linuxMinimal; # break the cyclic dependency
     autoconf = buildPackages.autoconf269;

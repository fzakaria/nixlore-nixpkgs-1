From: "JohnyLPM" <johnyparreirinhamarques@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] move package to appropriate location
Date: Mon, 27 May 2024 21:51:51 +0000
Message-ID: <315196.patch.83a2e102fc2b@nixpkgs.nixlore.dev>
In-Reply-To: <315196@nixpkgs.nixlore.dev>
References: <315196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315196/commits/83a2e102fc2b3ce2941dfb2841f546dc5bc7e27a
X-GitHub-Login: Johny-LPM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/supergfxctl-plasmoid/default.nix     | 55 -------------------
 .../su/supergfxctl-plasmoid/package.nix       | 55 +++++++++++++++++++
 2 files changed, 55 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/applications/misc/supergfxctl-plasmoid/default.nix
 create mode 100644 pkgs/by-name/su/supergfxctl-plasmoid/package.nix

diff --git a/pkgs/applications/misc/supergfxctl-plasmoid/default.nix b/pkgs/applications/misc/supergfxctl-plasmoid/default.nix
deleted file mode 100644
index 79433301e3d1..000000000000
--- a/pkgs/applications/misc/supergfxctl-plasmoid/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, cmake
-, gcc
-, hicolor-icon-theme
-, kdePackages
-}:
-
-stdenv.mkDerivation rec {
-  pname = "supergfxctl-plasmoid";
-  version = "2.0.0";
-
-  src = fetchFromGitLab {
-    owner = "jhyub";
-    repo = pname;
-    rev = "v2.0.0";
-    sha256 = "1c9s3mab6p8bbanc1b5ypb5rjl5n9ma32814ra1amdpxa1n6cwwv";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    kdePackages.extra-cmake-modules
-    gcc
-  ];
-
-  buildInputs = [
-    hicolor-icon-theme
-    kdePackages.wrapQtAppsHook
-    kdePackages.kcoreaddons
-    kdePackages.kconfig
-    kdePackages.ki18n
-    kdePackages.kirigami
-    kdePackages.ksvg
-    kdePackages.libplasma
-    kdePackages.full
-    kdePackages.frameworkintegration
-  ];
-
-  buildPhase = ''
-    cmake -DBUILD_WITH_QT6=ON ..
-    make
-  '';
-
-  meta = with lib; {
-    description = "KDE Plasma plasmoid for supergfxctl";
-    longDescription = ''
-      KDE Plasma plasmoid for supergfxctl
-      Built as a C++/QML Plasmoid
-    '';
-    license = licenses.mpl20;
-    homepage = "https://gitlab.com/Jhyub/supergfxctl-plasmoid";
-    maintainers = with maintainers; [ johnylpm ];
-  };
-}
diff --git a/pkgs/by-name/su/supergfxctl-plasmoid/package.nix b/pkgs/by-name/su/supergfxctl-plasmoid/package.nix
new file mode 100644
index 000000000000..79433301e3d1
--- /dev/null
+++ b/pkgs/by-name/su/supergfxctl-plasmoid/package.nix
@@ -0,0 +1,55 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, cmake
+, gcc
+, hicolor-icon-theme
+, kdePackages
+}:
+
+stdenv.mkDerivation rec {
+  pname = "supergfxctl-plasmoid";
+  version = "2.0.0";
+
+  src = fetchFromGitLab {
+    owner = "jhyub";
+    repo = pname;
+    rev = "v2.0.0";
+    sha256 = "1c9s3mab6p8bbanc1b5ypb5rjl5n9ma32814ra1amdpxa1n6cwwv";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+    gcc
+  ];
+
+  buildInputs = [
+    hicolor-icon-theme
+    kdePackages.wrapQtAppsHook
+    kdePackages.kcoreaddons
+    kdePackages.kconfig
+    kdePackages.ki18n
+    kdePackages.kirigami
+    kdePackages.ksvg
+    kdePackages.libplasma
+    kdePackages.full
+    kdePackages.frameworkintegration
+  ];
+
+  buildPhase = ''
+    cmake -DBUILD_WITH_QT6=ON ..
+    make
+  '';
+
+  meta = with lib; {
+    description = "KDE Plasma plasmoid for supergfxctl";
+    longDescription = ''
+      KDE Plasma plasmoid for supergfxctl
+      Built as a C++/QML Plasmoid
+    '';
+    license = licenses.mpl20;
+    homepage = "https://gitlab.com/Jhyub/supergfxctl-plasmoid";
+    maintainers = with maintainers; [ johnylpm ];
+  };
+}

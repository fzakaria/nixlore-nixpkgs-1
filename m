From: "Sreehari Sreedev" <me@ssree.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qtgreet: init at 2.0.1
Date: Mon, 26 Feb 2024 09:26:19 +0000
Message-ID: <291531.patch.a14f14d4daff@nixpkgs.nixlore.dev>
In-Reply-To: <291531@nixpkgs.nixlore.dev>
References: <291531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291531/commits/a14f14d4daffb47a4580f0f212d8340f052fa488
X-GitHub-Login: sreehax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../display-managers/greetd/qtgreet.nix       | 70 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/applications/display-managers/greetd/qtgreet.nix

diff --git a/pkgs/applications/display-managers/greetd/qtgreet.nix b/pkgs/applications/display-managers/greetd/qtgreet.nix
new file mode 100644
index 000000000000..f06e393be696
--- /dev/null
+++ b/pkgs/applications/display-managers/greetd/qtgreet.nix
@@ -0,0 +1,70 @@
+{ stdenv
+, lib
+, fetchFromGitLab
+, pkg-config
+, meson
+, ninja
+, qtbase
+, qttools
+, qtwayland
+, wrapQtAppsHook
+, dfl-applications
+, dfl-ipc
+, dfl-login1
+, dfl-utils
+, wayqt
+, wayland
+, wlroots
+, cmake
+, mpv
+, pixman
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qtgreet";
+  version = "2.0.1";
+
+  src = fetchFromGitLab {
+    owner = "marcusbritanicus";
+    repo = "QtGreet";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Lm7OdB9/o7BltPusuxTIuPQ4w23rCIKugEsjGR5vgVg=";
+  };
+
+  nativeBuildInputs = [
+    wrapQtAppsHook
+    pkg-config
+    meson
+    ninja
+    qttools
+    cmake
+  ];
+
+  buildInputs = [
+    qtbase
+    wlroots
+    wayqt
+    wayland
+    dfl-applications
+    dfl-ipc
+    dfl-login1
+    dfl-utils
+    mpv
+    pixman
+    qtwayland
+  ];
+
+  mesonFlags = [
+    "-Duse_qt_version=qt6"
+    "-Dnodynpath=true"
+  ];
+
+  meta = with lib; {
+    description = "Qt based greeter for greetd, to be run under wayfire or similar wlr-based compositors.";
+    homepage = "https://gitlab.com/marcusbritanicus/QtGreet";
+    maintainers = with maintainers; [ sreehax ];
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    mainProgram = "qtgreet";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 295b6a1a589d..bf5d91494fca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31493,6 +31493,7 @@ with pkgs;
     dlm = callPackage ../applications/display-managers/greetd/dlm.nix { };
     greetd = callPackage ../applications/display-managers/greetd { };
     gtkgreet = callPackage ../applications/display-managers/greetd/gtkgreet.nix { };
+    qtgreet = qt6Packages.callPackage ../applications/display-managers/greetd/qtgreet.nix { };
     regreet = callPackage ../applications/display-managers/greetd/regreet.nix { };
     tuigreet = callPackage ../applications/display-managers/greetd/tuigreet.nix { };
     wlgreet = callPackage ../applications/display-managers/greetd/wlgreet.nix { };

From: "Sreehari Sreedev" <me@ssree.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dfl libraries: init at 0.2.0
Date: Mon, 26 Feb 2024 09:26:18 +0000
Message-ID: <291531.patch.e760109b8ac7@nixpkgs.nixlore.dev>
In-Reply-To: <291531@nixpkgs.nixlore.dev>
References: <291531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291531/commits/e760109b8ac7f0a1c61b90e5a37a702015432ec7
X-GitHub-Login: sreehax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/dfl/applications.nix            | 52 +++++++++++++++++++
 pkgs/development/libraries/dfl/ipc.nix        | 46 ++++++++++++++++
 pkgs/development/libraries/dfl/login1.nix     | 46 ++++++++++++++++
 pkgs/development/libraries/dfl/utils.nix      | 46 ++++++++++++++++
 pkgs/top-level/qt6-packages.nix               |  5 ++
 5 files changed, 195 insertions(+)
 create mode 100644 pkgs/development/libraries/dfl/applications.nix
 create mode 100644 pkgs/development/libraries/dfl/ipc.nix
 create mode 100644 pkgs/development/libraries/dfl/login1.nix
 create mode 100644 pkgs/development/libraries/dfl/utils.nix

diff --git a/pkgs/development/libraries/dfl/applications.nix b/pkgs/development/libraries/dfl/applications.nix
new file mode 100644
index 000000000000..b470cc72da82
--- /dev/null
+++ b/pkgs/development/libraries/dfl/applications.nix
@@ -0,0 +1,52 @@
+{ stdenv
+, lib
+, fetchFromGitLab
+, meson
+, ninja
+, pkg-config
+, qttools
+, qtbase
+, dfl-ipc
+, cmake
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dfl-applications";
+  version = "0.2.0";
+
+  src = fetchFromGitLab {
+    owner = "desktop-frameworks";
+    repo = "applications";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-I6W37tThshlL79lmMipJqynXsfjFRw6WzLPPw0dvqH4=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    qttools
+    cmake
+  ];
+
+  buildInputs = [
+    dfl-ipc
+    qtbase
+  ];
+
+  mesonFlags = [
+    "-Duse_qt_version=qt6"
+  ];
+
+  dontWrapQtApps = true;
+
+  outputs = [ "out" "dev" ];
+
+  meta = {
+    homepage = "https://gitlab.com/desktop-frameworks/applications";
+    description = "This library provides a thin wrapper around QApplication, QGuiApplication and QCoreApplication, to provide
+single-instance functionality.";
+    maintainers = with lib.maintainers; [ sreehax ];
+    license = lib.licenses.gpl3Only;
+  };
+})
diff --git a/pkgs/development/libraries/dfl/ipc.nix b/pkgs/development/libraries/dfl/ipc.nix
new file mode 100644
index 000000000000..82a9ca9d73ab
--- /dev/null
+++ b/pkgs/development/libraries/dfl/ipc.nix
@@ -0,0 +1,46 @@
+{ stdenv
+, lib
+, fetchFromGitLab
+, meson
+, ninja
+, pkg-config
+, qttools
+, qtbase
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dfl-ipc";
+  version = "0.2.0";
+
+  src = fetchFromGitLab {
+    owner = "desktop-frameworks";
+    repo = "ipc";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Dz9ilrA/w+LR7cG7JBykC6n32s00kPoUayQtXuTkdss=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    qttools
+  ];
+
+  buildInputs = [
+    qtbase
+  ];
+
+  mesonFlags = [
+    "-Duse_qt_version=qt6"
+  ];
+
+  dontWrapQtApps = true;
+
+  outputs = [ "out" "dev" ];
+
+  meta = {
+    homepage = "https://gitlab.com/desktop-frameworks/ipc";
+    description = "A very simple set of IPC classes for inter-process communication.";
+    maintainers = with lib.maintainers; [ sreehax ];
+    license = lib.licenses.gpl3Only;
+  };
+})
diff --git a/pkgs/development/libraries/dfl/login1.nix b/pkgs/development/libraries/dfl/login1.nix
new file mode 100644
index 000000000000..12dee975afd9
--- /dev/null
+++ b/pkgs/development/libraries/dfl/login1.nix
@@ -0,0 +1,46 @@
+{ stdenv
+, lib
+, fetchFromGitLab
+, meson
+, ninja
+, pkg-config
+, qttools
+, qtbase
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dfl-login1";
+  version = "0.2.0";
+
+  src = fetchFromGitLab {
+    owner = "desktop-frameworks";
+    repo = "login1";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-3BiYN8CdRTvopQuEfpemfAM3pQ7DAlCvZepBEf7IXiU=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    qttools
+  ];
+
+  buildInputs = [
+    qtbase
+  ];
+
+  mesonFlags = [
+    "-Duse_qt_version=qt6"
+  ];
+
+  dontWrapQtApps = true;
+
+  outputs = [ "out" "dev" ];
+
+  meta = {
+    homepage = "https://gitlab.com/desktop-frameworks/login1";
+    description = "Implementation of systemd/elogind for DFL";
+    maintainers = with lib.maintainers; [ sreehax ];
+    license = lib.licenses.gpl3Only;
+  };
+})
diff --git a/pkgs/development/libraries/dfl/utils.nix b/pkgs/development/libraries/dfl/utils.nix
new file mode 100644
index 000000000000..7220e673fc49
--- /dev/null
+++ b/pkgs/development/libraries/dfl/utils.nix
@@ -0,0 +1,46 @@
+{ stdenv
+, lib
+, fetchFromGitLab
+, meson
+, ninja
+, pkg-config
+, qttools
+, qtbase
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dfl-utils";
+  version = "0.2.0";
+
+  src = fetchFromGitLab {
+    owner = "desktop-frameworks";
+    repo = "utils";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-IxWYxQP9y51XbZAR+VOex/GYZblAWs8KmoaoFvU0rCY=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    qttools
+  ];
+
+  buildInputs = [
+    qtbase
+  ];
+
+  mesonFlags = [
+    "-Duse_qt_version=qt6"
+  ];
+
+  dontWrapQtApps = true;
+
+  outputs = [ "out" "dev" ];
+
+  meta = {
+    homepage = "https://gitlab.com/desktop-frameworks/utils";
+    description = "Some utilities for DFL";
+    maintainers = with lib.maintainers; [ sreehax ];
+    license = lib.licenses.gpl3Only;
+  };
+})
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 3732386d8688..b4414f960b3e 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -31,6 +31,11 @@ makeScopeWithSplicing' {
   # LIBRARIES
   appstream-qt = callPackage ../development/libraries/appstream/qt.nix { };
 
+  dfl-applications = callPackage ../development/libraries/dfl/applications.nix { };
+  dfl-ipc = callPackage ../development/libraries/dfl/ipc.nix { };
+  dfl-login1 = callPackage ../development/libraries/dfl/login1.nix { };
+  dfl-utils = callPackage ../development/libraries/dfl/utils.nix { };
+
   kdsoap = callPackage ../development/libraries/kdsoap { };
 
   futuresql = callPackage ../development/libraries/futuresql { };

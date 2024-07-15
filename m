From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] birdtray: move to by-name
Date: Mon, 15 Jul 2024 13:08:36 +0000
Message-ID: <327363.patch.e62706860a54@nixpkgs.nixlore.dev>
In-Reply-To: <327363@nixpkgs.nixlore.dev>
References: <327363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327363/commits/e62706860a547681df8bde7a657d9c364325a2c6
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/birdtray/default.nix | 40 -------------------
 pkgs/by-name/bi/birdtray/package.nix        | 44 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 44 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/applications/misc/birdtray/default.nix
 create mode 100644 pkgs/by-name/bi/birdtray/package.nix

diff --git a/pkgs/applications/misc/birdtray/default.nix b/pkgs/applications/misc/birdtray/default.nix
deleted file mode 100644
index cbdb165a6484..000000000000
--- a/pkgs/applications/misc/birdtray/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ mkDerivation
-  , lib
-  , fetchFromGitHub
-
-  , cmake
-  , pkg-config
-  , qtbase
-  , qttools
-  , qtx11extras
-}:
-
-mkDerivation rec {
-  pname = "birdtray";
-  version = "1.11.4";
-
-  src = fetchFromGitHub {
-    owner = "gyunaev";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-rj8tPzZzgW0hXmq8c1LiunIX1tO/tGAaqDGJgCQda5M=";
-  };
-
-  nativeBuildInputs = [ cmake pkg-config ];
-  buildInputs = [
-    qtbase qttools qtx11extras
-  ];
-
-  # Wayland support is broken.
-  # https://github.com/gyunaev/birdtray/issues/113#issuecomment-621742315
-  qtWrapperArgs = [ "--set QT_QPA_PLATFORM xcb" ];
-
-  meta = with lib; {
-    description = "Mail system tray notification icon for Thunderbird";
-    mainProgram = "birdtray";
-    homepage = "https://github.com/gyunaev/birdtray";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ Flakebi ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/bi/birdtray/package.nix b/pkgs/by-name/bi/birdtray/package.nix
new file mode 100644
index 000000000000..38f2e11acd98
--- /dev/null
+++ b/pkgs/by-name/bi/birdtray/package.nix
@@ -0,0 +1,44 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, pkg-config
+, libsForQt5
+}:
+
+stdenv.mkDerivation rec {
+  pname = "birdtray";
+  version = "1.11.4";
+
+  src = fetchFromGitHub {
+    owner = "gyunaev";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-rj8tPzZzgW0hXmq8c1LiunIX1tO/tGAaqDGJgCQda5M=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qttools
+    libsForQt5.qtx11extras
+  ];
+
+  # Wayland support is broken.
+  # https://github.com/gyunaev/birdtray/issues/113#issuecomment-621742315
+  qtWrapperArgs = [ "--set QT_QPA_PLATFORM xcb" ];
+
+  meta = with lib; {
+    description = "Mail system tray notification icon for Thunderbird";
+    mainProgram = "birdtray";
+    homepage = "https://github.com/gyunaev/birdtray";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ Flakebi ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e74e5060f2e7..4f05e0af17d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4213,8 +4213,6 @@ with pkgs;
 
   binwalk = with python3Packages; toPythonApplication binwalk;
 
-  birdtray = libsForQt5.callPackage ../applications/misc/birdtray { };
-
   blitz = callPackage ../development/libraries/blitz { };
 
   blockbook = callPackage ../servers/blockbook { };

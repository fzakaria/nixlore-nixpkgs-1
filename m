From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tartan: 0.3.0-unstable-2021-12-13 -> 0.3.0-unstable-2023-10-11
Date: Mon, 13 May 2024 19:00:30 +0000
Message-ID: <311443.patch.6dd36412f26c@nixpkgs.nixlore.dev>
In-Reply-To: <311443@nixpkgs.nixlore.dev>
References: <311443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311443/commits/6dd36412f26cdccbf74b3ccfcb8cb1613d418e37
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also reformatted with `nixfmt-rfc-style` and moved to `by-name`
---
 pkgs/by-name/ta/tartan/package.nix            | 54 +++++++++++++++++++
 .../tools/analysis/tartan/default.nix         | 53 ------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 54 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/ta/tartan/package.nix
 delete mode 100644 pkgs/development/tools/analysis/tartan/default.nix

diff --git a/pkgs/by-name/ta/tartan/package.nix b/pkgs/by-name/ta/tartan/package.nix
new file mode 100644
index 000000000000..d7d4d4a6f745
--- /dev/null
+++ b/pkgs/by-name/ta/tartan/package.nix
@@ -0,0 +1,54 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  llvmPackages,
+  gobject-introspection,
+  glib,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation {
+  pname = "tartan";
+  version = "0.3.0-unstable-2023-10-11";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "tartan";
+    repo = "tartan";
+    rev = "4a7c945535d746d3d874ebebc0217715d674a862";
+    hash = "sha256-DYvbBGgytf1JOYKejZB+ReehD8iKm1n4BhMmLQURay0=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    gobject-introspection
+    glib
+    llvmPackages.libclang
+    llvmPackages.libllvm
+  ];
+
+  passthru = {
+    updateScript = unstableGitUpdater {
+      # The updater tries src.url by default, which does not exist for fetchFromGitLab (fetchurl).
+      url = "https://gitlab.freedesktop.org/tartan/tartan.git";
+    };
+  };
+
+  meta = with lib; {
+    broken = stdenv.isDarwin;
+    description = "Tools and Clang plugins for developing code with GLib";
+    homepage = "https://gitlab.freedesktop.org/tartan/tartan";
+    license = licenses.gpl3Plus;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/development/tools/analysis/tartan/default.nix b/pkgs/development/tools/analysis/tartan/default.nix
deleted file mode 100644
index f56a6260e7f1..000000000000
--- a/pkgs/development/tools/analysis/tartan/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitLab
-, meson
-, ninja
-, pkg-config
-, llvmPackages
-, gobject-introspection
-, glib
-, unstableGitUpdater
-}:
-
-stdenv.mkDerivation rec {
-  pname = "tartan";
-  version = "0.3.0-unstable-2021-12-23";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.freedesktop.org";
-    owner = "tartan";
-    repo = "tartan";
-    rev = "bd4ea95d8b3ce1258491e9fac7fcc37d2b241a16";
-    sha256 = "l3duPt8Kh/JljzOV+Dm26XbS7gZ+mmFfYUYofWSJRyo=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    gobject-introspection
-    glib
-    llvmPackages.libclang
-    llvmPackages.libllvm
-  ];
-
-  passthru = {
-    updateScript = unstableGitUpdater {
-      # The updater tries src.url by default, which does not exist for fetchFromGitLab (fetchurl).
-      url = "https://gitlab.freedesktop.org/tartan/tartan.git";
-    };
-  };
-
-  meta = with lib; {
-    broken = stdenv.isDarwin;
-    description = "Tools and Clang plugins for developing code with GLib";
-    homepage = "https://freedesktop.org/wiki/Software/tartan";
-    license = licenses.gpl3Plus;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ jtojnar ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6aab5726b385..a49bfccbf7e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13471,8 +13471,6 @@ with pkgs;
 
   tarssh = callPackage ../servers/tarssh { };
 
-  tartan = callPackage ../development/tools/analysis/tartan { };
-
   tartube = callPackage ../applications/video/tartube { };
 
   tartube-yt-dlp = callPackage ../applications/video/tartube {

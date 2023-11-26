From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fnott: move to `pkgs/by-name`
Date: Sun, 26 Nov 2023 16:14:35 +0000
Message-ID: <270182.patch.097d123c29b4@nixpkgs.nixlore.dev>
In-Reply-To: <270182@nixpkgs.nixlore.dev>
References: <270182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270182/commits/097d123c29b4d420b31cf84274f576117cff4285
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/fnott/default.nix | 66 ------------------------
 pkgs/by-name/fn/fnott/package.nix        | 66 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 -
 3 files changed, 66 insertions(+), 68 deletions(-)
 delete mode 100644 pkgs/applications/misc/fnott/default.nix
 create mode 100644 pkgs/by-name/fn/fnott/package.nix

diff --git a/pkgs/applications/misc/fnott/default.nix b/pkgs/applications/misc/fnott/default.nix
deleted file mode 100644
index 8e4327bc80c3..000000000000
--- a/pkgs/applications/misc/fnott/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{ stdenv
-, lib
-, gitUpdater
-, fetchFromGitea
-, pkg-config
-, meson
-, ninja
-, scdoc
-, wayland-scanner
-, fontconfig
-, freetype
-, pixman
-, libpng
-, tllist
-, wayland
-, wayland-protocols
-, dbus
-, fcft
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fnott";
-  version = "1.4.1";
-
-  src = fetchFromGitea {
-    domain = "codeberg.org";
-    owner = "dnkl";
-    repo = "fnott";
-    rev = version;
-    hash = "sha256-8SKInlj54BP3Gn/DNVoLN62+Dfa8G5d/q2xGUXXdsjo=";
-  };
-
-  strictDeps = true;
-  depsBuildBuild = [
-    pkg-config
-  ];
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-    scdoc
-    wayland-scanner
-  ];
-  buildInputs = [
-    fontconfig
-    freetype
-    pixman
-    libpng
-    tllist
-    wayland
-    wayland-protocols
-    dbus
-    fcft
-  ];
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = {
-    homepage = "https://codeberg.org/dnkl/fnott";
-    description = "Keyboard driven and lightweight Wayland notification daemon for wlroots-based compositors";
-    license = with lib.licenses; [ mit zlib ];
-    maintainers = with lib.maintainers; [ polykernel ];
-    mainProgram = "fnott";
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/fn/fnott/package.nix b/pkgs/by-name/fn/fnott/package.nix
new file mode 100644
index 000000000000..8e4327bc80c3
--- /dev/null
+++ b/pkgs/by-name/fn/fnott/package.nix
@@ -0,0 +1,66 @@
+{ stdenv
+, lib
+, gitUpdater
+, fetchFromGitea
+, pkg-config
+, meson
+, ninja
+, scdoc
+, wayland-scanner
+, fontconfig
+, freetype
+, pixman
+, libpng
+, tllist
+, wayland
+, wayland-protocols
+, dbus
+, fcft
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fnott";
+  version = "1.4.1";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "dnkl";
+    repo = "fnott";
+    rev = version;
+    hash = "sha256-8SKInlj54BP3Gn/DNVoLN62+Dfa8G5d/q2xGUXXdsjo=";
+  };
+
+  strictDeps = true;
+  depsBuildBuild = [
+    pkg-config
+  ];
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    scdoc
+    wayland-scanner
+  ];
+  buildInputs = [
+    fontconfig
+    freetype
+    pixman
+    libpng
+    tllist
+    wayland
+    wayland-protocols
+    dbus
+    fcft
+  ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    homepage = "https://codeberg.org/dnkl/fnott";
+    description = "Keyboard driven and lightweight Wayland notification daemon for wlroots-based compositors";
+    license = with lib.licenses; [ mit zlib ];
+    maintainers = with lib.maintainers; [ polykernel ];
+    mainProgram = "fnott";
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aa9f3fa62b1e..f0535ff9c8fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31438,8 +31438,6 @@ with pkgs;
 
   flowtime = callPackage ../applications/misc/flowtime { };
 
-  fnott = callPackage ../applications/misc/fnott { };
-
   furnace = callPackage ../applications/audio/furnace {
     inherit (darwin.apple_sdk.frameworks) Cocoa;
   };

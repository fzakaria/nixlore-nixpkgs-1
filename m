From: "Ludovico Piero" <lewdovico@gnuweeb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mako: migrate to `pkgs/by-name`
Date: Sun, 12 May 2024 10:47:17 +0000
Message-ID: <311029.patch.a145b3e91571@nixpkgs.nixlore.dev>
In-Reply-To: <311029@nixpkgs.nixlore.dev>
References: <311029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311029/commits/a145b3e9157199baaf19bfa8ab0962a2a95e2ce6
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ludovico Piero <lewdovico@gnuweeb.org>
---
 pkgs/applications/misc/mako/default.nix | 39 -------------------------
 pkgs/by-name/ma/mako/package.nix        | 39 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 39 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/applications/misc/mako/default.nix
 create mode 100644 pkgs/by-name/ma/mako/package.nix

diff --git a/pkgs/applications/misc/mako/default.nix b/pkgs/applications/misc/mako/default.nix
deleted file mode 100644
index ad518f00e582..000000000000
--- a/pkgs/applications/misc/mako/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, meson, ninja, pkg-config, scdoc
-, systemd, pango, cairo, gdk-pixbuf, jq, bash
-, wayland, wayland-protocols
-, wrapGAppsHook3 }:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mako";
-  version = "1.9.0";
-
-  src = fetchFromGitHub {
-    owner = "emersion";
-    repo = "mako";
-    rev = "refs/tags/v${finalAttrs.version}";
-    sha256 = "sha256-QtYtondP7E5QXLRnmcaOQlAm9fKXctfjxeUFqK6FnnE=";
-  };
-
-  nativeBuildInputs = [ meson ninja pkg-config scdoc wayland-protocols wrapGAppsHook3 ];
-  buildInputs = [ systemd pango cairo gdk-pixbuf wayland ];
-
-  mesonFlags = [
-    "-Dzsh-completions=true"
-    "-Dsd-bus-provider=libsystemd"
-  ];
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix PATH : "${lib.makeBinPath [ systemd /* for busctl */ jq bash ]}"
-    )
-  '';
-
-  meta = {
-    description = "A lightweight Wayland notification daemon";
-    homepage = "https://wayland.emersion.fr/mako/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dywedir synthetica ];
-    platforms = lib.platforms.linux;
-    mainProgram = "mako";
-  };
-})
diff --git a/pkgs/by-name/ma/mako/package.nix b/pkgs/by-name/ma/mako/package.nix
new file mode 100644
index 000000000000..ad518f00e582
--- /dev/null
+++ b/pkgs/by-name/ma/mako/package.nix
@@ -0,0 +1,39 @@
+{ lib, stdenv, fetchFromGitHub, meson, ninja, pkg-config, scdoc
+, systemd, pango, cairo, gdk-pixbuf, jq, bash
+, wayland, wayland-protocols
+, wrapGAppsHook3 }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mako";
+  version = "1.9.0";
+
+  src = fetchFromGitHub {
+    owner = "emersion";
+    repo = "mako";
+    rev = "refs/tags/v${finalAttrs.version}";
+    sha256 = "sha256-QtYtondP7E5QXLRnmcaOQlAm9fKXctfjxeUFqK6FnnE=";
+  };
+
+  nativeBuildInputs = [ meson ninja pkg-config scdoc wayland-protocols wrapGAppsHook3 ];
+  buildInputs = [ systemd pango cairo gdk-pixbuf wayland ];
+
+  mesonFlags = [
+    "-Dzsh-completions=true"
+    "-Dsd-bus-provider=libsystemd"
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : "${lib.makeBinPath [ systemd /* for busctl */ jq bash ]}"
+    )
+  '';
+
+  meta = {
+    description = "A lightweight Wayland notification daemon";
+    homepage = "https://wayland.emersion.fr/mako/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dywedir synthetica ];
+    platforms = lib.platforms.linux;
+    mainProgram = "mako";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f4e2cba31d5..3b81207a9d12 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32663,8 +32663,6 @@ with pkgs;
 
   makeself = callPackage ../applications/misc/makeself { };
 
-  mako = callPackage ../applications/misc/mako { };
-
   mandelbulber = libsForQt5.callPackage ../applications/graphics/mandelbulber { };
 
   mapmap = libsForQt5.callPackage ../applications/video/mapmap { };

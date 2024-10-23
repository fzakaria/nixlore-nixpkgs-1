From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] gtklock: move to pkgs/by-name
Date: Wed, 23 Oct 2024 08:27:36 +0000
Message-ID: <350671.patch.76bd26326b69@nixpkgs.nixlore.dev>
In-Reply-To: <350671@nixpkgs.nixlore.dev>
References: <350671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350671/commits/76bd26326b692c788d16cfab4e57676ac9bd5878
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtklock/package.nix    | 57 ++++++++++++++++++++++++++
 pkgs/tools/wayland/gtklock/default.nix | 57 --------------------------
 pkgs/top-level/all-packages.nix        |  2 -
 3 files changed, 57 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/gt/gtklock/package.nix
 delete mode 100644 pkgs/tools/wayland/gtklock/default.nix

diff --git a/pkgs/by-name/gt/gtklock/package.nix b/pkgs/by-name/gt/gtklock/package.nix
new file mode 100644
index 000000000000..79e3870b81a4
--- /dev/null
+++ b/pkgs/by-name/gt/gtklock/package.nix
@@ -0,0 +1,57 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, scdoc
+, pkg-config
+, wrapGAppsHook3
+, gtk3
+, pam
+, gtk-session-lock
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gtklock";
+  version = "3.0.0";
+
+  src = fetchFromGitHub {
+    owner = "jovanlanik";
+    repo = "gtklock";
+    rev = "v${version}";
+    hash = "sha256-B6pySjiwPBRFb4avE9NHsS1KkWMPW81DAqYro/wtrmQ=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    scdoc
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    pam
+    gtk-session-lock
+  ];
+
+  strictDeps = true;
+
+  installFlags = [
+    "DESTDIR=$(out)"
+    "PREFIX="
+  ];
+
+  meta = with lib; {
+    description = "GTK-based lockscreen for Wayland";
+    longDescription = ''
+      Important note: for gtklock to work you need to set "security.pam.services.gtklock = {};" manually.
+    ''; # Following  nixpkgs/pkgs/applications/window-managers/sway/lock.nix
+    homepage = "https://github.com/jovanlanik/gtklock";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ dit7ya aleksana ];
+    platforms = platforms.linux;
+    mainProgram = "gtklock";
+  };
+}
diff --git a/pkgs/tools/wayland/gtklock/default.nix b/pkgs/tools/wayland/gtklock/default.nix
deleted file mode 100644
index 79e3870b81a4..000000000000
--- a/pkgs/tools/wayland/gtklock/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, meson
-, ninja
-, scdoc
-, pkg-config
-, wrapGAppsHook3
-, gtk3
-, pam
-, gtk-session-lock
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gtklock";
-  version = "3.0.0";
-
-  src = fetchFromGitHub {
-    owner = "jovanlanik";
-    repo = "gtklock";
-    rev = "v${version}";
-    hash = "sha256-B6pySjiwPBRFb4avE9NHsS1KkWMPW81DAqYro/wtrmQ=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    scdoc
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtk3
-    pam
-    gtk-session-lock
-  ];
-
-  strictDeps = true;
-
-  installFlags = [
-    "DESTDIR=$(out)"
-    "PREFIX="
-  ];
-
-  meta = with lib; {
-    description = "GTK-based lockscreen for Wayland";
-    longDescription = ''
-      Important note: for gtklock to work you need to set "security.pam.services.gtklock = {};" manually.
-    ''; # Following  nixpkgs/pkgs/applications/window-managers/sway/lock.nix
-    homepage = "https://github.com/jovanlanik/gtklock";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ dit7ya aleksana ];
-    platforms = platforms.linux;
-    mainProgram = "gtklock";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4de9da69dcc9..64baeb662bef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14388,8 +14388,6 @@ with pkgs;
 
   gpxsee = gpxsee-qt5;
 
-  gtklock = callPackage ../tools/wayland/gtklock { };
-
   gtklock-playerctl-module = callPackage ../tools/wayland/gtklock/playerctl-module.nix { };
 
   gtklock-powerbar-module = callPackage ../tools/wayland/gtklock/powerbar-module.nix { };

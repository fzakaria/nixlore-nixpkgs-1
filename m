From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] phoc: migrate to by-name
Date: Sat, 25 Jan 2025 10:43:26 +0000
Message-ID: <376649.patch.1f2758af98b3@nixpkgs.nixlore.dev>
In-Reply-To: <376649@nixpkgs.nixlore.dev>
References: <376649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376649/commits/1f2758af98b3b4b188ce974eb3a207c2a151b662
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/phoc/default.nix | 100 ------------------------
 pkgs/by-name/ph/phoc/package.nix        | 100 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |   4 -
 3 files changed, 100 insertions(+), 104 deletions(-)
 delete mode 100644 pkgs/applications/misc/phoc/default.nix
 create mode 100644 pkgs/by-name/ph/phoc/package.nix

diff --git a/pkgs/applications/misc/phoc/default.nix b/pkgs/applications/misc/phoc/default.nix
deleted file mode 100644
index 19dc0653c753..000000000000
--- a/pkgs/applications/misc/phoc/default.nix
+++ /dev/null
@@ -1,100 +0,0 @@
-{ lib
-, stdenv
-, stdenvNoCC
-, fetchFromGitLab
-, meson
-, ninja
-, pkg-config
-, python3
-, wayland-scanner
-, wrapGAppsHook3
-, libinput
-, gobject-introspection
-, mutter
-, gnome-desktop
-, glib
-, gtk3
-, json-glib
-, wayland
-, libdrm
-, libxkbcommon
-, wlroots
-, xorg
-, directoryListingUpdater
-, nixosTests
-, testers
-, gmobile
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "phoc";
-  version = "0.44.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    group = "World";
-    owner = "Phosh";
-    repo = "phoc";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-KaCQtORMJUM7/BLD+Jnbunhd/9/3NYWYx/XMYMo27hI=";
-  };
-
-  nativeBuildInputs = [
-    gobject-introspection
-    meson
-    ninja
-    pkg-config
-    python3
-    wayland-scanner
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    libdrm.dev
-    libxkbcommon
-    libinput
-    glib
-    gtk3
-    gnome-desktop
-    # For keybindings settings schemas
-    mutter
-    json-glib
-    wayland
-    finalAttrs.wlroots
-    xorg.xcbutilwm
-    gmobile
-  ];
-
-  mesonFlags = ["-Dembed-wlroots=disabled"];
-
-  # Patch wlroots to remove a check which crashes Phosh.
-  # This patch can be found within the phoc source tree.
-  wlroots = wlroots.overrideAttrs (old: {
-    patches = (old.patches or []) ++ [
-      (stdenvNoCC.mkDerivation {
-        name = "0001-Revert-layer-shell-error-on-0-dimension-without-anch.patch";
-        inherit (finalAttrs) src;
-        preferLocalBuild = true;
-        allowSubstitutes = false;
-        installPhase = "cp subprojects/packagefiles/wlroots/$name $out";
-      })
-    ];
-  });
-
-  passthru = {
-    tests.phosh = nixosTests.phosh;
-    tests.version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-    };
-    updateScript = directoryListingUpdater { };
-  };
-
-  meta = with lib; {
-    description = "Wayland compositor for mobile phones like the Librem 5";
-    mainProgram = "phoc";
-    homepage = "https://gitlab.gnome.org/World/Phosh/phoc";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ masipcat zhaofengli ];
-    platforms = platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/ph/phoc/package.nix b/pkgs/by-name/ph/phoc/package.nix
new file mode 100644
index 000000000000..eb5d3c32b3c5
--- /dev/null
+++ b/pkgs/by-name/ph/phoc/package.nix
@@ -0,0 +1,100 @@
+{ lib
+, stdenv
+, stdenvNoCC
+, fetchFromGitLab
+, meson
+, ninja
+, pkg-config
+, python3
+, wayland-scanner
+, wrapGAppsHook3
+, libinput
+, gobject-introspection
+, mutter
+, gnome-desktop
+, glib
+, gtk3
+, json-glib
+, wayland
+, libdrm
+, libxkbcommon
+, wlroots_0_17
+, xorg
+, directoryListingUpdater
+, nixosTests
+, testers
+, gmobile
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "phoc";
+  version = "0.44.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    group = "World";
+    owner = "Phosh";
+    repo = "phoc";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-KaCQtORMJUM7/BLD+Jnbunhd/9/3NYWYx/XMYMo27hI=";
+  };
+
+  nativeBuildInputs = [
+    gobject-introspection
+    meson
+    ninja
+    pkg-config
+    python3
+    wayland-scanner
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    libdrm.dev
+    libxkbcommon
+    libinput
+    glib
+    gtk3
+    gnome-desktop
+    # For keybindings settings schemas
+    mutter
+    json-glib
+    wayland
+    finalAttrs.wlroots
+    xorg.xcbutilwm
+    gmobile
+  ];
+
+  mesonFlags = ["-Dembed-wlroots=disabled"];
+
+  # Patch wlroots to remove a check which crashes Phosh.
+  # This patch can be found within the phoc source tree.
+  wlroots = wlroots_0_17.overrideAttrs (old: {
+    patches = (old.patches or []) ++ [
+      (stdenvNoCC.mkDerivation {
+        name = "0001-Revert-layer-shell-error-on-0-dimension-without-anch.patch";
+        inherit (finalAttrs) src;
+        preferLocalBuild = true;
+        allowSubstitutes = false;
+        installPhase = "cp subprojects/packagefiles/wlroots/$name $out";
+      })
+    ];
+  });
+
+  passthru = {
+    tests.phosh = nixosTests.phosh;
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+    updateScript = directoryListingUpdater { };
+  };
+
+  meta = with lib; {
+    description = "Wayland compositor for mobile phones like the Librem 5";
+    mainProgram = "phoc";
+    homepage = "https://gitlab.gnome.org/World/Phosh/phoc";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ masipcat zhaofengli ];
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5750b99a5dc1..7cb482bc375f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4669,10 +4669,6 @@ with pkgs;
 
   pfstools = libsForQt5.callPackage ../tools/graphics/pfstools { };
 
-  phoc = callPackage ../applications/misc/phoc {
-    wlroots = wlroots_0_17;
-  };
-
   piper-train = callPackage ../tools/audio/piper/train.nix { };
   piper-tts = callPackage ../tools/audio/piper { };
 

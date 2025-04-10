From: "Ludovico Piero" <lewdovico@gnuweeb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cagebreak: move to `pkgs/by-name`
Date: Thu, 10 Apr 2025 19:24:55 +0000
Message-ID: <397785.patch.35faad743778@nixpkgs.nixlore.dev>
In-Reply-To: <397785@nixpkgs.nixlore.dev>
References: <397785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397785/commits/35faad743778cebc6faaabfa060a6e950f02a9a1
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ludovico Piero <lewdovico@gnuweeb.org>
---
 .../window-managers/cagebreak/default.nix     | 97 -------------------
 pkgs/by-name/ca/cagebreak/package.nix         | 97 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 97 insertions(+), 101 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/cagebreak/default.nix
 create mode 100644 pkgs/by-name/ca/cagebreak/package.nix

diff --git a/pkgs/applications/window-managers/cagebreak/default.nix b/pkgs/applications/window-managers/cagebreak/default.nix
deleted file mode 100644
index fd427d167a04..000000000000
--- a/pkgs/applications/window-managers/cagebreak/default.nix
+++ /dev/null
@@ -1,97 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cairo,
-  fontconfig,
-  libdrm,
-  libevdev,
-  libinput,
-  libxkbcommon,
-  xcbutilwm,
-  makeWrapper,
-  meson,
-  ninja,
-  nixosTests,
-  pango,
-  pixman,
-  pkg-config,
-  scdoc,
-  systemd,
-  wayland,
-  wayland-protocols,
-  wayland-scanner,
-  withXwayland ? true,
-  xwayland,
-  wlroots,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "cagebreak";
-  version = "2.4.0";
-
-  src = fetchFromGitHub {
-    owner = "project-repo";
-    repo = pname;
-    rev = version;
-    hash = "sha256-eJLYv9CalBTOQEOMRg/5ctHByrkA44pfS7K3H4XTdSc=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    meson
-    ninja
-    pkg-config
-    scdoc
-    wayland-scanner
-  ];
-
-  buildInputs = [
-    cairo
-    fontconfig
-    libdrm
-    libevdev
-    libinput
-    libxkbcommon
-    xcbutilwm
-    pango
-    pixman
-    systemd
-    wayland
-    wayland-protocols
-    wlroots
-  ];
-
-  mesonFlags = [
-    "-Dman-pages=true"
-    "-Dversion_override=${version}"
-    "-Dxwayland=${lib.boolToString withXwayland}"
-  ];
-
-  postPatch = ''
-    # TODO: investigate why is this happening
-    sed -i -e 's|<drm_fourcc.h>|<libdrm/drm_fourcc.h>|' *.c
-
-    # Patch cagebreak to read its default configuration from $out/share/cagebreak
-    sed -i "s|/etc/xdg/cagebreak|$out/share/cagebreak|" meson.build cagebreak.c
-    substituteInPlace meson.build \
-      --replace "/usr/share/licenses" "$out/share/licenses"
-  '';
-
-  postFixup = lib.optionalString withXwayland ''
-    wrapProgram $out/bin/cagebreak \
-      --prefix PATH : "${lib.makeBinPath [ xwayland ]}"
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/project-repo/cagebreak";
-    description = "Wayland tiling compositor inspired by ratpoison";
-    license = licenses.mit;
-    maintainers = with maintainers; [ berbiche ];
-    platforms = platforms.linux;
-    changelog = "https://github.com/project-repo/cagebreak/blob/${version}/Changelog.md";
-    mainProgram = "cagebreak";
-  };
-
-  passthru.tests.basic = nixosTests.cagebreak;
-}
diff --git a/pkgs/by-name/ca/cagebreak/package.nix b/pkgs/by-name/ca/cagebreak/package.nix
new file mode 100644
index 000000000000..0e0c87db4530
--- /dev/null
+++ b/pkgs/by-name/ca/cagebreak/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cairo,
+  fontconfig,
+  libdrm,
+  libevdev,
+  libinput,
+  libxkbcommon,
+  xcbutilwm,
+  makeWrapper,
+  meson,
+  ninja,
+  nixosTests,
+  pango,
+  pixman,
+  pkg-config,
+  scdoc,
+  systemd,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  withXwayland ? true,
+  xwayland,
+  wlroots_0_18,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cagebreak";
+  version = "2.4.0";
+
+  src = fetchFromGitHub {
+    owner = "project-repo";
+    repo = pname;
+    rev = version;
+    hash = "sha256-eJLYv9CalBTOQEOMRg/5ctHByrkA44pfS7K3H4XTdSc=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    meson
+    ninja
+    pkg-config
+    scdoc
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    cairo
+    fontconfig
+    libdrm
+    libevdev
+    libinput
+    libxkbcommon
+    xcbutilwm
+    pango
+    pixman
+    systemd
+    wayland
+    wayland-protocols
+    wlroots_0_18
+  ];
+
+  mesonFlags = [
+    "-Dman-pages=true"
+    "-Dversion_override=${version}"
+    "-Dxwayland=${lib.boolToString withXwayland}"
+  ];
+
+  postPatch = ''
+    # TODO: investigate why is this happening
+    sed -i -e 's|<drm_fourcc.h>|<libdrm/drm_fourcc.h>|' *.c
+
+    # Patch cagebreak to read its default configuration from $out/share/cagebreak
+    sed -i "s|/etc/xdg/cagebreak|$out/share/cagebreak|" meson.build cagebreak.c
+    substituteInPlace meson.build \
+      --replace "/usr/share/licenses" "$out/share/licenses"
+  '';
+
+  postFixup = lib.optionalString withXwayland ''
+    wrapProgram $out/bin/cagebreak \
+      --prefix PATH : "${lib.makeBinPath [ xwayland ]}"
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/project-repo/cagebreak";
+    description = "Wayland tiling compositor inspired by ratpoison";
+    license = licenses.mit;
+    maintainers = with maintainers; [ berbiche ];
+    platforms = platforms.linux;
+    changelog = "https://github.com/project-repo/cagebreak/blob/${version}/Changelog.md";
+    mainProgram = "cagebreak";
+  };
+
+  passthru.tests.basic = nixosTests.cagebreak;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e1b5549027a2..8a619c3d7db4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19518,10 +19518,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreServices;
   };
 
-  cagebreak = callPackage ../applications/window-managers/cagebreak {
-    wlroots = wlroots_0_18;
-  };
-
   zrythm = callPackage ../applications/audio/zrythm {
     inherit (plasma5Packages) breeze-icons;
   };

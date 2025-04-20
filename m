From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cage: move to by-name
Date: Sun, 20 Apr 2025 03:27:02 +0000
Message-ID: <400244.patch.9128335d3449@nixpkgs.nixlore.dev>
In-Reply-To: <400244@nixpkgs.nixlore.dev>
References: <400244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400244/commits/9128335d3449e45027bb2c564eed2c04d6bc20be
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/cage/default.nix          | 75 -------------------
 pkgs/by-name/ca/cage/package.nix              | 75 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 75 insertions(+), 77 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/cage/default.nix
 create mode 100644 pkgs/by-name/ca/cage/package.nix

diff --git a/pkgs/applications/window-managers/cage/default.nix b/pkgs/applications/window-managers/cage/default.nix
deleted file mode 100644
index d11cb43ba4fd..000000000000
--- a/pkgs/applications/window-managers/cage/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  wayland-scanner,
-  scdoc,
-  makeWrapper,
-  wlroots_0_18,
-  wayland,
-  wayland-protocols,
-  pixman,
-  libxkbcommon,
-  xcbutilwm,
-  systemd,
-  libGL,
-  libX11,
-  xwayland ? null,
-  nixosTests,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "cage";
-  version = "0.2.0";
-
-  src = fetchFromGitHub {
-    owner = "cage-kiosk";
-    repo = "cage";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-2SFtz62z0EF8cpFTC6wGi125MD4a5mkXqP/C+7fH+3g=";
-  };
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    wayland-scanner
-    scdoc
-    makeWrapper
-  ];
-
-  buildInputs = [
-    wlroots_0_18
-    wayland
-    wayland-protocols
-    pixman
-    libxkbcommon
-    xcbutilwm
-    systemd
-    libGL
-    libX11
-  ];
-
-  postFixup = lib.optionalString wlroots_0_18.enableXWayland ''
-    wrapProgram $out/bin/cage --prefix PATH : "${xwayland}/bin"
-  '';
-
-  # Tests Cage using the NixOS module by launching xterm:
-  passthru.tests.basic-nixos-module-functionality = nixosTests.cage;
-
-  meta = {
-    description = "Wayland kiosk that runs a single, maximized application";
-    homepage = "https://www.hjdskes.nl/projects/cage/";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ primeos ];
-    mainProgram = "cage";
-  };
-})
diff --git a/pkgs/by-name/ca/cage/package.nix b/pkgs/by-name/ca/cage/package.nix
new file mode 100644
index 000000000000..d11cb43ba4fd
--- /dev/null
+++ b/pkgs/by-name/ca/cage/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  wayland-scanner,
+  scdoc,
+  makeWrapper,
+  wlroots_0_18,
+  wayland,
+  wayland-protocols,
+  pixman,
+  libxkbcommon,
+  xcbutilwm,
+  systemd,
+  libGL,
+  libX11,
+  xwayland ? null,
+  nixosTests,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cage";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "cage-kiosk";
+    repo = "cage";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2SFtz62z0EF8cpFTC6wGi125MD4a5mkXqP/C+7fH+3g=";
+  };
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wayland-scanner
+    scdoc
+    makeWrapper
+  ];
+
+  buildInputs = [
+    wlroots_0_18
+    wayland
+    wayland-protocols
+    pixman
+    libxkbcommon
+    xcbutilwm
+    systemd
+    libGL
+    libX11
+  ];
+
+  postFixup = lib.optionalString wlroots_0_18.enableXWayland ''
+    wrapProgram $out/bin/cage --prefix PATH : "${xwayland}/bin"
+  '';
+
+  # Tests Cage using the NixOS module by launching xterm:
+  passthru.tests.basic-nixos-module-functionality = nixosTests.cage;
+
+  meta = {
+    description = "Wayland kiosk that runs a single, maximized application";
+    homepage = "https://www.hjdskes.nl/projects/cage/";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ primeos ];
+    mainProgram = "cage";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d006489cf50e..df208ae32c00 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13822,8 +13822,6 @@ with pkgs;
 
   breezy = with python3Packages; toPythonApplication breezy;
 
-  cage = callPackage ../applications/window-managers/cage { };
-
   calf = callPackage ../applications/audio/calf {
     inherit (gnome2) libglade;
   };

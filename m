From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kmidimon: init at 1.4.1
Date: Wed, 19 Feb 2025 00:04:26 +0000
Message-ID: <383204.patch.507dc2767776@nixpkgs.nixlore.dev>
In-Reply-To: <383204@nixpkgs.nixlore.dev>
References: <383204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383204/commits/507dc27677763d72b70fa793b7347915901c27bf
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/km/kmidimon/package.nix | 54 ++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/km/kmidimon/package.nix

diff --git a/pkgs/by-name/km/kmidimon/package.nix b/pkgs/by-name/km/kmidimon/package.nix
new file mode 100644
index 000000000000..d395e51eac94
--- /dev/null
+++ b/pkgs/by-name/km/kmidimon/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  nix-update-script,
+  qt6,
+  qt6Packages,
+  cmake,
+  alsa-lib,
+  pandoc,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kmidimon";
+  version = "1.4.1";
+  src = fetchFromGitHub {
+    owner = "pedrolcl";
+    repo = "kmidimon";
+    tag = "RELEASE_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
+    hash = "sha256-cITRv/k7NJvTPJYNjDXb21ctr69ThIJppmBwrmj7O74=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+    pandoc
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qttools
+    qt6.qt5compat
+    qt6Packages.drumstick
+    alsa-lib
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Drumstick MIDI Monitor";
+    longDescription = ''
+      Drumstick MIDI Monitor logs MIDI events coming from MIDI external ports or
+      applications via the ALSA sequencer, and from SMF (Standard MIDI files) or
+      WRK (Cakewalk/Sonar) files. It is especially useful for debugging MIDI
+      software or your MIDI setup.
+    '';
+    homepage = "https://github.com/pedrolcl/kmidimon";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ qweered ];
+    platforms = lib.platforms.linux;
+  };
+})

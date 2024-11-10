From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libprojectm: init at 4.1.4
Date: Sun, 10 Nov 2024 20:51:52 +0000
Message-ID: <355064.patch.21c1b1149d28@nixpkgs.nixlore.dev>
In-Reply-To: <355064@nixpkgs.nixlore.dev>
References: <355064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355064/commits/21c1b1149d286d144a1ca8178dc46d54130d98a0
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libprojectm/package.nix | 46 +++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/li/libprojectm/package.nix

diff --git a/pkgs/by-name/li/libprojectm/package.nix b/pkgs/by-name/li/libprojectm/package.nix
new file mode 100644
index 000000000000..b67e2d525519
--- /dev/null
+++ b/pkgs/by-name/li/libprojectm/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libGL,
+  xorg,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libprojectm";
+  version = "4.1.4";
+
+  src = fetchFromGitHub {
+    owner = "projectM-visualizer";
+    repo = "projectm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gf1k9iSDARp6/M2/Po1wdOEY6y/QG2nq5uhSFU6bxAM=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    libGL
+    xorg.libX11
+  ];
+
+  strictDeps = true;
+
+  meta = {
+    description = "Cross-platform Milkdrop-compatible Music Visualization Library";
+    homepage = "https://github.com/projectM-visualizer/projectm";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ fgaz ];
+    platforms = lib.platforms.all;
+    longDescription = ''
+      The open-source project that reimplements the esteemed Winamp Milkdrop by
+      Geiss in a more modern, cross-platform reusable library.
+      Read an audio input and produces mesmerizing visuals, detecting tempo, and
+      rendering advanced equations into a limitless array of user-contributed visualizations.
+    '';
+  };
+})

From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bionic-translation: init at 0-unstable-2025-07-07
Date: Tue, 19 Nov 2024 10:49:54 +0000
Message-ID: <357220.patch.a2d02d3eade9@nixpkgs.nixlore.dev>
In-Reply-To: <357220@nixpkgs.nixlore.dev>
References: <357220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357220/commits/a2d02d3eade9f7516d95a7dc9a63d73bdbcc664d
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/bi/bionic-translation/package.nix | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/bi/bionic-translation/package.nix

diff --git a/pkgs/by-name/bi/bionic-translation/package.nix b/pkgs/by-name/bi/bionic-translation/package.nix
new file mode 100644
index 000000000000..ac4dd2c2f324
--- /dev/null
+++ b/pkgs/by-name/bi/bionic-translation/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  mesa,
+  wayland,
+  libglvnd,
+  libbsd,
+  libunwind,
+  libelf,
+  meson,
+  pkg-config,
+  ninja,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bionic-translation";
+  version = "0-unstable-2025-07-07";
+
+  src = fetchFromGitLab {
+    owner = "android_translation_layer";
+    repo = "bionic_translation";
+    rev = "18c65637bf02dba86415dd009036b72f62cbb37d";
+    hash = "sha256-cqmWT9mbYJRLaX1Ey0lDfRFYM7JXuwayDN4o2WJIAVc=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    libbsd
+    libelf
+    libglvnd
+    libunwind
+    mesa
+    wayland
+  ];
+
+  meta = {
+    description = "Set of libraries for loading bionic-linked .so files on musl/glibc";
+    homepage = "https://gitlab.com/android_translation_layer/bionic_translation";
+    # No license specified yet
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ onny ];
+  };
+})

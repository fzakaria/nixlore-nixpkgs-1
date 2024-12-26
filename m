From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] libhighscore: init at 0-unstable-2025-12-06
Date: Thu, 26 Dec 2024 23:07:24 +0000
Message-ID: <368431.patch.6f56a92a85fc@nixpkgs.nixlore.dev>
In-Reply-To: <368431@nixpkgs.nixlore.dev>
References: <368431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368431/commits/6f56a92a85fc8ed236d0d02696365c4c4e105201
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libhighscore/package.nix | 54 ++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/li/libhighscore/package.nix

diff --git a/pkgs/by-name/li/libhighscore/package.nix b/pkgs/by-name/li/libhighscore/package.nix
new file mode 100644
index 000000000000..47a8c87eeb4a
--- /dev/null
+++ b/pkgs/by-name/li/libhighscore/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  glib,
+  vala,
+  gobject-introspection,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation {
+  pname = "libhighscore";
+  version = "0-unstable-2025-12-06";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "alicem";
+    repo = "libhighscore";
+    rev = "6920d96b440ccfc070fc87c39c51beab8ac053bd";
+    hash = "sha256-JXfPLPHA3HwXRG6sT/5TSMbtU+BqBh/+ZVrzJxW0xLg=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    glib # For glib-mkenums
+    gobject-introspection # For g-ir-scanner
+    vala # For vapigen
+  ];
+
+  # In highscore-1.pc
+  propagatedBuildInputs = [
+    glib
+  ];
+
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
+    description = "Interface for porting emulators to Highscore";
+    homepage = "https://gitlab.gnome.org/alicem/libhighscore";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [
+      chuangzhu
+      aleksana
+    ];
+    platforms = lib.platforms.linux;
+  };
+}

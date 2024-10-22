From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gtuber: init at 0-unstable-2024-10-11
Date: Tue, 22 Oct 2024 12:02:13 +0000
Message-ID: <350471.patch.e4f41d5598f8@nixpkgs.nixlore.dev>
In-Reply-To: <350471@nixpkgs.nixlore.dev>
References: <350471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350471/commits/e4f41d5598f860bd93de3dc4b53547c4c0db1be2
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtuber/package.nix | 56 ++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/gt/gtuber/package.nix

diff --git a/pkgs/by-name/gt/gtuber/package.nix b/pkgs/by-name/gt/gtuber/package.nix
new file mode 100644
index 000000000000..71e504cb8e5f
--- /dev/null
+++ b/pkgs/by-name/gt/gtuber/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  gobject-introspection,
+  vala,
+  glib,
+  libsoup_3,
+  json-glib,
+  libxml2,
+  gst_all_1,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation {
+  pname = "gtuber";
+  version = "0-unstable-2024-10-11";
+
+  src = fetchFromGitHub {
+    owner = "Rafostar";
+    repo = "gtuber";
+    rev = "468bf02a8adcf69b1bd6dd7b5dbcdcc0bfdb6922";
+    hash = "sha256-pEiHqcxkrxZRD9xW/R9DNDdp5foxaHK2SAuzmPNegaY=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gobject-introspection # For g-ir-scanner
+    vala # For vapigen
+  ];
+  buildInputs = [
+    glib
+    libsoup_3
+    json-glib
+    libxml2
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+  ];
+
+  passthru = {
+    updateScript = unstableGitUpdater { };
+  };
+
+  meta = {
+    description = "GStreamer plugin for streaming videos from websites";
+    homepage = "https://rafostar.github.io/gtuber/";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ chuangzhu ];
+    platforms = lib.platforms.unix;
+  };
+}

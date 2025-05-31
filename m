From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] daikhan: init at 0.1-alpha4
Date: Sat, 31 May 2025 19:22:02 +0000
Message-ID: <412742.patch.8ed6873a985c@nixpkgs.nixlore.dev>
In-Reply-To: <412742@nixpkgs.nixlore.dev>
References: <412742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412742/commits/8ed6873a985c1e22def014415a82f8a4297e1b36
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daikhan/package.nix | 66 +++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/da/daikhan/package.nix

diff --git a/pkgs/by-name/da/daikhan/package.nix b/pkgs/by-name/da/daikhan/package.nix
new file mode 100644
index 000000000000..136a40931a14
--- /dev/null
+++ b/pkgs/by-name/da/daikhan/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  vala,
+  desktop-file-utils,
+  appstream,
+  appstream-glib,
+  blueprint-compiler,
+  wrapGAppsHook4,
+  libadwaita,
+  gst_all_1,
+  xxHash,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "daikhan";
+  version = "0.1-alpha4";
+
+  src = fetchFromGitLab {
+    owner = "daikhan";
+    repo = "daikhan";
+    tag = finalAttrs.version;
+    hash = "sha256-ocaeAm7ug56v9x4oPsfSeKp151OU1HuXkvm1WBazCC4=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    vala
+    desktop-file-utils
+    appstream
+    appstream-glib
+    blueprint-compiler
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    libadwaita
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-ugly
+    gst_all_1.gst-plugins-rs
+    xxHash
+  ];
+
+  mesonFlags = [
+    (lib.mesonOption "profile" "stable")
+  ];
+
+  meta = {
+    description = "Media player for the modern desktop";
+    homepage = "https://gitlab.com/daikhan/daikhan";
+    changelog = "https://gitlab.com/daikhan/daikhan/-/blob/${finalAttrs.version}/NEWS";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ arthsmn ];
+    mainProgram = "daikhan";
+    platforms = lib.platforms.linux;
+  };
+})

From: "Michael Evans" <michaelgrahamevans@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flatpak-xdg-utils: init at 1.0.6
Date: Wed, 26 Mar 2025 15:03:15 +0000
Message-ID: <393407.patch.b474165b61a8@nixpkgs.nixlore.dev>
In-Reply-To: <393407@nixpkgs.nixlore.dev>
References: <393407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393407/commits/b474165b61a8597b20b94138d1c565658e42df8e
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatpak-xdg-utils/package.nix | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/fl/flatpak-xdg-utils/package.nix

diff --git a/pkgs/by-name/fl/flatpak-xdg-utils/package.nix b/pkgs/by-name/fl/flatpak-xdg-utils/package.nix
new file mode 100644
index 000000000000..6ca52f1f2144
--- /dev/null
+++ b/pkgs/by-name/fl/flatpak-xdg-utils/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  fetchFromGitHub,
+  glib,
+  meson,
+  ninja,
+  nix-update-script,
+  pkg-config,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "flatpak-xdg-utils";
+  version = "1.0.6";
+
+  src = fetchFromGitHub {
+    owner = "flatpak";
+    repo = "flatpak-xdg-utils";
+    tag = finalAttrs.version;
+    hash = "sha256-j5A5msgKjQSIvCvFSZGL8QfwH+SJGJ4S3PPCHOmM/bk=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    glib
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/flatpak/flatpak-xdg-utils/releases/tag/${finalAttrs.version}";
+    description = "Commandline utilities for use inside Flatpak sandboxes";
+    homepage = "https://flatpak.org/";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ michaelgrahamevans ];
+    platforms = lib.platforms.linux;
+  };
+})

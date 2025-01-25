From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ignition: init at 1.1.0
Date: Sat, 25 Jan 2025 16:50:37 +0000
Message-ID: <376747.patch.2877009d5fc1@nixpkgs.nixlore.dev>
In-Reply-To: <376747@nixpkgs.nixlore.dev>
References: <376747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376747/commits/2877009d5fc1ce4bde9b038827610731efc82f47
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ig/ignition/package.nix | 56 ++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/ig/ignition/package.nix

diff --git a/pkgs/by-name/ig/ignition/package.nix b/pkgs/by-name/ig/ignition/package.nix
new file mode 100644
index 000000000000..c1d2695364bf
--- /dev/null
+++ b/pkgs/by-name/ig/ignition/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  blueprint-compiler,
+  gjs,
+  glib,
+  gtk3,
+  desktop-file-utils,
+  ninja,
+  libadwaita,
+  pkg-config,
+  cmake,
+  appstream,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ignition";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "flattool";
+    repo = "ignition";
+    tag = version;
+    hash = "sha256-tkSMWXSqT+L8y3xUd16p34gF86PhJYg35/kgL2Ha4OI=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    blueprint-compiler
+    ninja
+    pkg-config
+    cmake
+    appstream
+  ];
+
+  buildInputs = [
+    glib
+    gjs
+    gtk3
+    libadwaita
+    desktop-file-utils
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  meta = {
+    description = "Manage your startup apps and scripts on Freedesktop Linux distros";
+    homepage = "https://github.com/flattool/ignition";
+    mainProgram = "io.github.flattool.Ignition";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ aucub ];
+  };
+}

From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libphidget22: init at 0-unstable-2024-04-11
Date: Mon, 26 Aug 2024 05:46:22 +0000
Message-ID: <337398.patch.7732e956a82f@nixpkgs.nixlore.dev>
In-Reply-To: <337398@nixpkgs.nixlore.dev>
References: <337398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337398/commits/7732e956a82f0ab9211d317f23e80aa044d5a420
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libphidget22/package.nix      | 31 ++++++++++++++++
 pkgs/by-name/li/libphidget22extra/package.nix | 35 +++++++++++++++++++
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/li/libphidget22/package.nix
 create mode 100644 pkgs/by-name/li/libphidget22extra/package.nix

diff --git a/pkgs/by-name/li/libphidget22/package.nix b/pkgs/by-name/li/libphidget22/package.nix
new file mode 100644
index 000000000000..8dd3d5e2f475
--- /dev/null
+++ b/pkgs/by-name/li/libphidget22/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  automake,
+  libusb1,
+}:
+
+stdenv.mkDerivation {
+  pname = "libphidget22";
+  version = "0-unstable-2024-04-11";
+
+  src = fetchurl {
+    url = "https://cdn.phidgets.com/downloads/phidget22/libraries/linux/libphidget22.tar.gz";
+    hash = "sha256-mDoYVs0LhBb3+vzKjzYr9EmcrztmA4cy9xh5ONxHaxI=";
+  };
+
+  nativeBuildInputs = [ automake ];
+
+  buildInputs = [ libusb1 ];
+
+  strictDeps = true;
+
+  meta = {
+    description = "Phidget Inc sensor boards and electronics Library";
+    homepage = "https://www.phidgets.com/docs/OS_-_Linux";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ mksafavi ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/li/libphidget22extra/package.nix b/pkgs/by-name/li/libphidget22extra/package.nix
new file mode 100644
index 000000000000..b67d2026b655
--- /dev/null
+++ b/pkgs/by-name/li/libphidget22extra/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  automake,
+  libusb1,
+  libphidget22,
+}:
+
+stdenv.mkDerivation {
+  pname = "libphidget22extra";
+  version = "0-unstable-2024-04-11";
+
+  src = fetchurl {
+    url = "https://cdn.phidgets.com/downloads/phidget22/libraries/linux/libphidget22extra.tar.gz";
+    hash = "sha256-UD6Crr1dl7c3NOAVNi3xrXJI3OYPLZBJX1MXVvbyEUE=";
+  };
+
+  nativeBuildInputs = [ automake ];
+
+  buildInputs = [
+    libphidget22
+    libusb1
+  ];
+
+  strictDeps = true;
+
+  meta = {
+    description = "Phidget Inc sensor boards and electronics extras library";
+    homepage = "https://www.phidgets.com/docs/OS_-_Linux";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ mksafavi ];
+    platforms = lib.platforms.linux;
+  };
+}

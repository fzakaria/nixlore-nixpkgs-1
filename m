From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/58] libphidget22: init at 0-unstable-2024-04-11
Date: Sat, 12 Oct 2024 17:24:58 +0000
Message-ID: <348119.patch.69cff31ea7e7@nixpkgs.nixlore.dev>
In-Reply-To: <348119@nixpkgs.nixlore.dev>
References: <348119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348119/commits/69cff31ea7e7f0a0305e037f33953912e86e5eda
X-GitHub-Login: thtrf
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

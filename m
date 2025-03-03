From: "x807x" <s10855168@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] usbfluxd: init at 1.0
Date: Mon, 03 Mar 2025 06:08:35 +0000
Message-ID: <386604.patch.8b1f7e96adca@nixpkgs.nixlore.dev>
In-Reply-To: <386604@nixpkgs.nixlore.dev>
References: <386604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386604/commits/8b1f7e96adca22356ab2578a6adb4327552a33b9
X-GitHub-Login: x807x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usbfluxd/package.nix | 52 ++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/us/usbfluxd/package.nix

diff --git a/pkgs/by-name/us/usbfluxd/package.nix b/pkgs/by-name/us/usbfluxd/package.nix
new file mode 100644
index 000000000000..db2d9490f68c
--- /dev/null
+++ b/pkgs/by-name/us/usbfluxd/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  libimobiledevice,
+  libusb1,
+  libusbmuxd,
+  usbmuxd,
+  libplist,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "usbfluxd";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "corellium";
+    repo = "usbfluxd";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tfAy3e2UssPlRB/8uReLS5f8N/xUUzbjs8sKNlr40T0=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    libimobiledevice
+    libusb1
+    libusbmuxd
+    usbmuxd
+    libplist
+  ];
+
+  postPatch = ''
+    substituteInPlace configure.ac \
+      --replace-fail 'with_static_libplist=yes' 'with_static_libplist=no'
+    substituteInPlace usbfluxd/utils.h \
+      --replace-fail PLIST_FORMAT_BINARY //PLIST_FORMAT_BINARY \
+      --replace-fail PLIST_FORMAT_XML, NOT_PLIST_FORMAT_XML
+  '';
+
+  meta = {
+    homepage = "https://github.com/corellium/usbfluxd";
+    description = "Redirects the standard usbmuxd socket to allow connections to local and remote usbmuxd instances so remote devices appear connected locally";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "usbfluxctl";
+    maintainers = with lib.maintainers; [ x807x ];
+  };
+})

From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtypec: init at 0.6.1
Date: Wed, 29 Nov 2023 00:28:08 +0000
Message-ID: <270763.patch.bd9441aebcb5@nixpkgs.nixlore.dev>
In-Reply-To: <270763@nixpkgs.nixlore.dev>
References: <270763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270763/commits/bd9441aebcb5af2c997a1d756800a103a8fa5575
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Cole Mickens <cole.mickens@gmail.com>
Signed-off-by: Daniel Schaefer <git@danielschaefer.me>
---
 pkgs/by-name/li/libtypec/package.nix | 63 ++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/li/libtypec/package.nix

diff --git a/pkgs/by-name/li/libtypec/package.nix b/pkgs/by-name/li/libtypec/package.nix
new file mode 100644
index 000000000000..74f6dea699a4
--- /dev/null
+++ b/pkgs/by-name/li/libtypec/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  libusb1,
+  systemd,
+  libudev0-shim,
+  gtk3, # utils
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libtypec";
+  version = "0.6.1";
+
+  src = fetchFromGitHub {
+    owner = "libtypec";
+    repo = pname;
+    rev = "${pname}-${version}";
+    hash = "sha256-XkT0bgBjoJTAFa9NLZdzbJSpchiXxKjeu88PeT/AlPY=";
+  };
+
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    libusb1
+    libudev0-shim
+    systemd
+    gtk3
+  ];
+
+  mesonFlags = [
+    (lib.mesonBool "utils" true)
+    "--prefix=${placeholder "dev"}"
+  ];
+
+  # Don't propagate out to the dev output to avoid pulling in GUI dependencies
+  propagatedBuildOutputs = [ "lib" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/libtypec/libtypec";
+    description = "generic diagnostic tool interface for usb-c ports";
+    longDescription = "libtypec is aimed to provide a generic interface abstracting all platform complexity for user space to develop tools for efficient USB-C port management. The library can also enable development of diagnostic and debug tools to debug system issues around USB-C/USB PD topology.";
+    platforms = platforms.linux;
+    license = with licenses; [
+      mit
+      gpl2Only
+    ];
+    maintainers = with maintainers; [ johnazoidberg ];
+  };
+}

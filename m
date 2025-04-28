From: "Savchenko Dmitriy" <apicalium@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam_fprint_grosshack: init at 0.3.0
Date: Mon, 28 Apr 2025 11:24:46 +0000
Message-ID: <402506.patch.96cf614ce296@nixpkgs.nixlore.dev>
In-Reply-To: <402506@nixpkgs.nixlore.dev>
References: <402506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402506/commits/96cf614ce296479d998cb71369bed031b20379b4
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pam_fprint_grosshack: pam fprint module fork
with subjectively better UX for fprint authentication;
fixes #395807
Upstream: https://gitlab.com/mishakmak/pam-fprint-grosshack
---
 .../pa/pam_fprint_grosshack/package.nix       | 64 +++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/pa/pam_fprint_grosshack/package.nix

diff --git a/pkgs/by-name/pa/pam_fprint_grosshack/package.nix b/pkgs/by-name/pa/pam_fprint_grosshack/package.nix
new file mode 100644
index 000000000000..fab6f54353ae
--- /dev/null
+++ b/pkgs/by-name/pa/pam_fprint_grosshack/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  pkg-config,
+  meson,
+  ninja,
+  glib,
+  libfprint,
+  polkit,
+  systemd,
+  pam,
+  libpam-wrapper,
+  dbus,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+
+  pname = "pam_fprint_grosshack";
+  version = "0.3.0";
+
+  src = fetchFromGitLab {
+    owner = "mishakmak";
+    repo = "pam-fprint-grosshack";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-obczZbf/oH4xGaVvp3y3ZyDdYhZnxlCWvL0irgEYIi0=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+  buildInputs = [
+    glib
+    dbus
+    libfprint
+    polkit
+    systemd
+    pam
+    libpam-wrapper
+  ];
+
+  mesonFlags = [
+    "-Dpam_modules_dir=${placeholder "out"}/lib/security"
+    "-Dsysconfdir=${placeholder "out"}/etc"
+    "-Ddbus_service_dir=${placeholder "out"}/share/dbus-1/system-services"
+    "-Dsystemd_system_unit_dir=${placeholder "out"}/lib/systemd/system"
+  ];
+
+  env = {
+    PKG_CONFIG_DBUS_1_INTERFACES_DIR = "${placeholder "out"}/share/dbus-1/interfaces";
+    PKG_CONFIG_POLKIT_GOBJECT_1_POLICYDIR = "${placeholder "out"}/share/polkit-1/actions";
+    PKG_CONFIG_DBUS_1_DATADIR = "${placeholder "out"}/share";
+  };
+
+  meta = {
+    description = "PAM Fprint module which implements the simultaneous password and fingerprint behaviour";
+    homepage = "https://gitlab.com/mishakmak/pam-fprint-grosshack";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ agvantibo ];
+  };
+})

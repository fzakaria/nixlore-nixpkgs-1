From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] intel-lpmd: init at 0.0.8
Date: Thu, 17 Oct 2024 04:21:33 +0000
Message-ID: <349198.patch.258dd6eaa66c@nixpkgs.nixlore.dev>
In-Reply-To: <349198@nixpkgs.nixlore.dev>
References: <349198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349198/commits/258dd6eaa66c1ba3e13b583ffee87c7aebc6ae68
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-lpmd/package.nix | 76 ++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/in/intel-lpmd/package.nix

diff --git a/pkgs/by-name/in/intel-lpmd/package.nix b/pkgs/by-name/in/intel-lpmd/package.nix
new file mode 100644
index 000000000000..e390a91ae77c
--- /dev/null
+++ b/pkgs/by-name/in/intel-lpmd/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  autoreconfHook,
+  pkg-config,
+
+  glib,
+  gtk-doc,
+  libnl,
+  libxml2,
+  systemd,
+  upower,
+
+  coreutils,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "intel-lpmd";
+  version = "0.0.8";
+
+  src = fetchFromGitHub {
+    owner = "intel";
+    repo = "intel-lpmd";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-Af8H+hX9S7+AlFxFvClsRgEgt+bYqy9T+IWUkbUPVEw=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+
+    glib
+    gtk-doc
+    libnl
+    libxml2
+    systemd
+    upower
+  ];
+
+  postPatch = ''
+    substituteInPlace "data/org.freedesktop.intel_lpmd.service.in" \
+      --replace-fail "/bin/false" "${lib.getExe' coreutils "false"}"
+
+    substituteInPlace "src/lpmd_dbus_server.c" \
+      --replace-fail "src/intel_lpmd_dbus_interface.xml" "${placeholder "out"}/share/dbus-1/interfaces/org.freedesktop.intel_lpmd.xml"
+  '';
+
+  configureFlags = [
+    ''--with-dbus-sys-dir="${placeholder "out"}/share/dbus-1/system.d"''
+    ''--with-systemdsystemunitdir="${placeholder "out"}/lib/systemd/system"''
+  ];
+
+  postInstall = ''
+    install -Dm644 src/intel_lpmd_dbus_interface.xml $out/share/dbus-1/interfaces/org.freedesktop.intel_lpmd.xml
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/intel/intel-lpmd";
+    description = "Linux daemon used to optimize active idle power.";
+    longDescription = ''
+      Intel Low Power Model Daemon is a Linux daemon used to optimize active
+      idle power. It selects a set of most power efficient CPUs based on
+      configuration file or CPU topology. Based on system utilization and other
+      hints, it puts the system into Low Power Mode by activate the power
+      efficient CPUs and disable the rest, and restore the system from Low Power
+      Mode by activating all CPUs.
+    '';
+
+    platforms = platforms.linux;
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ frontear ];
+
+    mainProgram = "intel_lpmd";
+  };
+})

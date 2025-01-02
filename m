From: "Vonixxx" <vonixxxwork@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vendor-reset-udev-rules: init at 0.1.0
Date: Thu, 02 Jan 2025 11:51:30 +0000
Message-ID: <370205.patch.d7ee8580bf5c@nixpkgs.nixlore.dev>
In-Reply-To: <370205@nixpkgs.nixlore.dev>
References: <370205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370205/commits/d7ee8580bf5cd79f3aacead46e07ab74818fc110
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vendor-reset-udev-rules: init at 0.1.0
---
 .../ve/vendor-reset-udev-rules/package.nix    | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ve/vendor-reset-udev-rules/package.nix

diff --git a/pkgs/by-name/ve/vendor-reset-udev-rules/package.nix b/pkgs/by-name/ve/vendor-reset-udev-rules/package.nix
new file mode 100644
index 000000000000..c7c58d7b83b2
--- /dev/null
+++ b/pkgs/by-name/ve/vendor-reset-udev-rules/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "vendor-reset-udev-rules";
+  version = "0.1.0";
+
+  udevRules = fetchurl {
+    url = "https://raw.githubusercontent.com/gnif/vendor-reset/refs/heads/master/udev/99-vendor-reset.rules";
+    hash = "sha256-uwV640EdOTjkidjgqKQmKkgD2z31JxhZCoeeZTcLqok=";
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    cp ${udevRules} 99-vendor-reset.rules
+    mkdir -p $out/lib/udev/rules.d
+    cp 99-vendor-reset.rules $out/lib/udev/rules.d/99-vendor-reset.rules
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/gnif/vendor-reset";
+    description = "Rules to ensure vendor-reset is loaded and the reset_method for our devices is set to 'device_specific' for kernel 5.15+";
+    platforms = platforms.linux;
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ vonixxx ];
+  };
+}

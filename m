From: "Ben Wagner" <64104085+bmwagner18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snander: init at 1.7.8
Date: Wed, 23 Apr 2025 03:17:56 +0000
Message-ID: <401003.patch.708f6593378e@nixpkgs.nixlore.dev>
In-Reply-To: <401003@nixpkgs.nixlore.dev>
References: <401003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401003/commits/708f6593378ea584f3395da7e87e2bf83a1cb653
X-GitHub-Login: bmwagner18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

snander: init at 1.7.8

Fix formatting; use finalAttrs instead of rec
---
 pkgs/by-name/sn/snander/package.nix | 53 +++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/sn/snander/package.nix

diff --git a/pkgs/by-name/sn/snander/package.nix b/pkgs/by-name/sn/snander/package.nix
new file mode 100644
index 000000000000..fa605f7476da
--- /dev/null
+++ b/pkgs/by-name/sn/snander/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+  libusb1,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "snander";
+  version = "1.7.8";
+
+  src = fetchFromGitHub {
+    owner = "Droid-Max";
+    repo = "SNANDer";
+    tag = "v.${finalAttrs.version}";
+    hash = "sha256-YsNWjlbUTAURD6eOt8ZVDBGMZT4w0hGFO6N42CdX2XA=";
+  };
+
+  buildInputs = [ libusb1 ];
+
+  makeFlags = [
+    "-C"
+    "src"
+  ];
+
+  installFlags = [
+    "DESTDIR=${placeholder "out"}"
+    "PREFIX="
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-h";
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      ''^v\.(\d+\.\d+\.\d+)$''
+    ];
+  };
+
+  meta = {
+    description = "Serial Nor/nAND/Eeprom programmeR (based on CH341A)";
+    homepage = "https://github.com/Droid-Max/SNANDer";
+    changelog = "https://github.com/Droid-Max/SNANDer/releases/tag/v.${finalAttrs.version}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ bmwagner18 ];
+    mainProgram = "snander";
+    platforms = lib.platforms.linux;
+  };
+})

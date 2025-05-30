From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xosd-xft: init at 1.1.0
Date: Fri, 30 May 2025 04:35:35 +0000
Message-ID: <412244.patch.565ca5671681@nixpkgs.nixlore.dev>
In-Reply-To: <412244@nixpkgs.nixlore.dev>
References: <412244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412244/commits/565ca5671681b57ecb7c4c4c81f0fb9994c10fc5
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xosd-xft/package.nix | 47 ++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/xo/xosd-xft/package.nix

diff --git a/pkgs/by-name/xo/xosd-xft/package.nix b/pkgs/by-name/xo/xosd-xft/package.nix
new file mode 100644
index 000000000000..73a71fee2062
--- /dev/null
+++ b/pkgs/by-name/xo/xosd-xft/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+  pkg-config,
+  xorg,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xosd-xft";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "kdmurthy";
+    repo = "libxosd-xft";
+    tag = finalAttrs.version;
+    hash = "sha256-hsI7KMDmqGoGExSI3K7JiKNoiwZMNLubekuEEgkmQTg=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+  buildInputs = with xorg; [
+    libXft
+    libXrandr
+    libXinerama
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/osd-echo";
+  versionCheckProgramArg = "--help";
+
+  updateScript = nix-update-script { };
+
+  meta = {
+    description = "Show text content with Xft/TTF fonts on X11 display";
+    homepage = "https://github.com/kdmurthy/libxosd-xft";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    platforms = lib.platforms.linux;
+  };
+})

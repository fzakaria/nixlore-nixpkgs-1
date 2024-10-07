From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dillo-plus: init at 3.3.0
Date: Mon, 07 Oct 2024 10:17:33 +0000
Message-ID: <347054.patch.b4ac8a595e12@nixpkgs.nixlore.dev>
In-Reply-To: <347054@nixpkgs.nixlore.dev>
References: <347054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347054/commits/b4ac8a595e12314076bb1c2060361a825f70f982
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dillo-plus/package.nix | 56 ++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/di/dillo-plus/package.nix

diff --git a/pkgs/by-name/di/dillo-plus/package.nix b/pkgs/by-name/di/dillo-plus/package.nix
new file mode 100644
index 000000000000..8247cee5781f
--- /dev/null
+++ b/pkgs/by-name/di/dillo-plus/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fltk,
+  giflib,
+  libjpeg,
+  libpng,
+  libXdmcp,
+  openssl,
+  pkg-config,
+  wget,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dillo-plus";
+  version = "3.3.0";
+
+  src = fetchFromGitHub {
+    owner = "crossbowerbt";
+    repo = "dillo-plus";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-NLerc1GXTdzuGVshXn7faK4vOu7wDVMiQNTljOF7OhA=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    fltk
+    giflib
+    libjpeg
+    libpng
+    libXdmcp
+    openssl
+  ];
+
+  strictDeps = true;
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "DOWNLOADER_TOOL=${lib.getExe wget}"
+    "INSTALL=install"
+  ];
+
+  meta = {
+    description = "Lightweight web browser based on Dillo but with many improvements, such as: support for http, https, gemini, gopher, epub, reader mode and more";
+    homepage = "https://github.com/crossbowerbt/dillo-plus";
+    changelog = "https://github.com/crossbowerbt/dillo-plus/blob/main/ChangeLog";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ fgaz ];
+    mainProgram = "dillo";
+    platforms = lib.platforms.all;
+  };
+})

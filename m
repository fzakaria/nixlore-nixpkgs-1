From: "Funkeleinhorn" <git@funkeleinhorn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ftx-prog: init at 0.4
Date: Tue, 28 May 2024 01:42:58 +0000
Message-ID: <315229.patch.90069952aca7@nixpkgs.nixlore.dev>
In-Reply-To: <315229@nixpkgs.nixlore.dev>
References: <315229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315229/commits/90069952aca7ff877427d3e63d356783db835e1c
X-GitHub-Login: funkeleinhorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I needed a utility to simply change the USB Descriptor in the EEPROM of
FTDI Chips. Thats why I add this utility to have an easy option
available on Nix.
---
 pkgs/by-name/ft/ftx-prog/package.nix | 42 ++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ft/ftx-prog/package.nix

diff --git a/pkgs/by-name/ft/ftx-prog/package.nix b/pkgs/by-name/ft/ftx-prog/package.nix
new file mode 100644
index 000000000000..2aa09b503c12
--- /dev/null
+++ b/pkgs/by-name/ft/ftx-prog/package.nix
@@ -0,0 +1,42 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  libftdi,
+  libusb1,
+  pkg-config,
+}:
+stdenv.mkDerivation (finalAttrs: {
+
+  pname = "ftx-prog";
+  version = "0.4";
+
+  src = fetchFromGitHub {
+    owner = "richardeoin";
+    repo = "ftx-prog";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-wBOzsJ1XIkswuwuCwGQk2Q+RUsGe5EOlbAhcf0R7rfc=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    libftdi
+    libusb1
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    mv ftx_prog $out/bin
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Command-line alternative to the FTDI FTProg utility for FTDI's FT-X series";
+    mainProgram = "ftx_prog";
+    homepage = "https://github.com/richardeoin/ftx-prog";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = [ lib.maintainers.funkeleinhorn ];
+  };
+})

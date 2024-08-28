From: "Enric Morales" <me@enric.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitrokey-trng-rs232-firmware: init at 1.0.0
Date: Wed, 28 Aug 2024 16:11:05 +0000
Message-ID: <337966.patch.c10401fd38a5@nixpkgs.nixlore.dev>
In-Reply-To: <337966@nixpkgs.nixlore.dev>
References: <337966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337966/commits/c10401fd38a54486783cf7e4f35f94c343003614
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Simon Bruder <simon@sbruder.de>
Co-authored-by: Abdullah Imad <me@imad.nyc>
Co-authored-by: Alberto Merino <amerinor01@gmail.com>
Co-authored-by: Enric Morales <me@enric.me>
Co-authored-by: Jack Leightcap <jack@leightcap.com>
Co-authored-by: Roland Coeurjoly <rolandcoeurjoly@gmail.com>
---
 .../nitrokey-trng-rs232-firmware/package.nix  | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ni/nitrokey-trng-rs232-firmware/package.nix

diff --git a/pkgs/by-name/ni/nitrokey-trng-rs232-firmware/package.nix b/pkgs/by-name/ni/nitrokey-trng-rs232-firmware/package.nix
new file mode 100644
index 000000000000..dea4e7e1dbf9
--- /dev/null
+++ b/pkgs/by-name/ni/nitrokey-trng-rs232-firmware/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkgsCross,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nitrokey-trng-rs232-firmware";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "Nitrokey";
+    repo = "nitrokey-trng-rs232-firmware";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-vY/9KAGB6lTkkjW9zUiHA3wD2d35cEBVBTr12bHCy4k=";
+  };
+
+  nativeBuildInputs = [ pkgsCross.avr.stdenv.cc ];
+
+  sourceRoot = "source/src";
+
+  makeFlags = [ "all" ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D TRNGSerial.bin $out/TRNGSerial.bin
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Firmware for the Nitrokey TRNG RS232 device";
+    longDescription = ''
+      This package does not provide an executable. It should be built using `nix-build -A nitrokey-trng-rs232-firmware` or `nix build nixpkgs#nitrokey-trng-rs232-firmware` and flashed using `libnitrokey`
+    '';
+    homepage = "https://github.com/Nitrokey/nitrokey-trng-rs232-firmware";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      amerino
+      imadnyc
+      kiike
+    ];
+    platforms = lib.platforms.linux;
+  };
+})

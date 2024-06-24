From: "wucke13" <wucke13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] soapyplutosdr: init at 0.2.2
Date: Mon, 24 Jun 2024 22:13:21 +0000
Message-ID: <322280.patch.a2aa8955b5c3@nixpkgs.nixlore.dev>
In-Reply-To: <322280@nixpkgs.nixlore.dev>
References: <322280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322280/commits/a2aa8955b5c34a55254b13e1fe10714832ab4d82
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapyplutosdr/package.nix | 52 +++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/so/soapyplutosdr/package.nix

diff --git a/pkgs/by-name/so/soapyplutosdr/package.nix b/pkgs/by-name/so/soapyplutosdr/package.nix
new file mode 100644
index 000000000000..07e4fda8cc76
--- /dev/null
+++ b/pkgs/by-name/so/soapyplutosdr/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  darwin,
+  libad9361,
+  libiio,
+  libusb1,
+  soapysdr,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "soapyplutosdr";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "pothosware";
+    repo = "SoapyPlutoSDR";
+    rev = "soapy-plutosdr-${finalAttrs.version}";
+    hash = "sha256-uXKvv/QRbYknqsLGlPFxSH7KLh0CucLjq4XEFFcieWw=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs =
+    [
+      libad9361
+      libiio
+      libusb1
+      soapysdr
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.apple_sdk.frameworks.Security
+      darwin.apple_sdk.frameworks.IOKit
+      darwin.libobjc
+    ];
+
+  cmakeFlags = [ "-DSoapySDR_DIR=${soapysdr}/share/cmake/SoapySDR/" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/pothosware/SoapyPlutoSDR";
+    changelog = "https://github.com/pothosware/SoapyPlutoSDR/blob/soapy-plutosdr-${finalAttrs.version}/Changelog.txt";
+    description = "SoapySDR plugin for Pluto SDR devices";
+    license = licenses.lgpl21;
+    maintainers = with maintainers; [ wucke13 ];
+    platforms = platforms.unix;
+  };
+})

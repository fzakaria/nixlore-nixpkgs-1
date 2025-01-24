From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] electron-cash: move to by-name and format
Date: Fri, 24 Jan 2025 01:50:22 +0000
Message-ID: <376281.patch.46254927013f@nixpkgs.nixlore.dev>
In-Reply-To: <376281@nixpkgs.nixlore.dev>
References: <376281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376281/commits/46254927013f394de68b27ee5d395f300b302142
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Noa Aarts <noa@voorwaarts.nl>
---
 .../misc/electron-cash/default.nix            |  95 ----------------
 pkgs/by-name/el/electron-cash/package.nix     | 105 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 105 insertions(+), 97 deletions(-)
 delete mode 100644 pkgs/applications/misc/electron-cash/default.nix
 create mode 100644 pkgs/by-name/el/electron-cash/package.nix

diff --git a/pkgs/applications/misc/electron-cash/default.nix b/pkgs/applications/misc/electron-cash/default.nix
deleted file mode 100644
index 2cdcfef62bac..000000000000
--- a/pkgs/applications/misc/electron-cash/default.nix
+++ /dev/null
@@ -1,95 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, python3Packages, wrapQtAppsHook
-, secp256k1, qtwayland }:
-
-python3Packages.buildPythonApplication rec {
-  pname = "electron-cash";
-  version = "4.3.1";
-
-  src = fetchFromGitHub {
-    owner = "Electron-Cash";
-    repo = "Electron-Cash";
-    tag = version;
-    sha256 = "sha256-xOyj5XerOwgfvI0qj7+7oshDvd18h5IeZvcJTis8nWo=";
-  };
-
-  build-system = with python3Packages; [
-    cython
-  ];
-
-  propagatedBuildInputs = with python3Packages; [
-    # requirements
-    pyaes
-    ecdsa
-    requests
-    qrcode
-    protobuf
-    jsonrpclib-pelix
-    pysocks
-    qdarkstyle
-    python-dateutil
-    stem
-    certifi
-    pathvalidate
-    dnspython
-    bitcoinrpc
-
-    # requirements-binaries
-    pyqt5
-    psutil
-    pycryptodomex
-    cryptography
-
-    # requirements-hw
-    trezor
-    keepkey
-    btchip-python
-    hidapi
-    pyopenssl
-    pyscard
-    pysatochip
-  ];
-
-  nativeBuildInputs = [ wrapQtAppsHook ];
-
-  buildInputs = [ ] ++ lib.optional stdenv.hostPlatform.isLinux qtwayland;
-
-  postPatch = ''
-    substituteInPlace contrib/requirements/requirements.txt \
-      --replace "qdarkstyle==2.6.8" "qdarkstyle<3"
-
-    substituteInPlace setup.py \
-      --replace "(share_dir" "(\"share\""
-  '';
-
-  # If secp256k1 wasn't added to the library path, the following warning is given:
-  #
-  #   Electron Cash was unable to find the secp256k1 library on this system.
-  #   Elliptic curve cryptography operations will be performed in slow
-  #   Python-only mode.
-  preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
-    makeWrapperArgs+=(
-      "--prefix" "LD_LIBRARY_PATH" ":" "${secp256k1}/lib"
-    )
-  '';
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    $out/bin/electron-cash help >/dev/null
-  '';
-
-  meta = with lib; {
-    description = "Bitcoin Cash SPV Wallet";
-    mainProgram = "electron-cash";
-    longDescription = ''
-      An easy-to-use Bitcoin Cash client featuring wallets generated from
-      mnemonic seeds (in addition to other, more advanced, wallet options)
-      and the ability to perform transactions without downloading a copy
-      of the blockchain.
-    '';
-    homepage = "https://www.electroncash.org/";
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ lassulus nyanloutre oxalica ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/by-name/el/electron-cash/package.nix b/pkgs/by-name/el/electron-cash/package.nix
new file mode 100644
index 000000000000..30b45cf1e2b1
--- /dev/null
+++ b/pkgs/by-name/el/electron-cash/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3Packages,
+  qt5,
+  secp256k1,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "electron-cash";
+  version = "4.3.1";
+
+  src = fetchFromGitHub {
+    owner = "Electron-Cash";
+    repo = "Electron-Cash";
+    tag = version;
+    sha256 = "sha256-xOyj5XerOwgfvI0qj7+7oshDvd18h5IeZvcJTis8nWo=";
+  };
+
+  build-system = with python3Packages; [
+    cython
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    # requirements
+    pyaes
+    ecdsa
+    requests
+    qrcode
+    protobuf
+    jsonrpclib-pelix
+    pysocks
+    qdarkstyle
+    python-dateutil
+    stem
+    certifi
+    pathvalidate
+    dnspython
+    bitcoinrpc
+
+    # requirements-binaries
+    pyqt5
+    psutil
+    pycryptodomex
+    cryptography
+
+    # requirements-hw
+    trezor
+    keepkey
+    btchip-python
+    hidapi
+    pyopenssl
+    pyscard
+    pysatochip
+  ];
+
+  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
+
+  buildInputs = [ ] ++ lib.optional stdenv.hostPlatform.isLinux qt5.qtwayland;
+
+  postPatch = ''
+    substituteInPlace contrib/requirements/requirements.txt \
+      --replace "qdarkstyle==2.6.8" "qdarkstyle<3"
+
+    substituteInPlace setup.py \
+      --replace "(share_dir" "(\"share\""
+  '';
+
+  # If secp256k1 wasn't added to the library path, the following warning is given:
+  #
+  #   Electron Cash was unable to find the secp256k1 library on this system.
+  #   Elliptic curve cryptography operations will be performed in slow
+  #   Python-only mode.
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+    makeWrapperArgs+=(
+      "--prefix" "LD_LIBRARY_PATH" ":" "${secp256k1}/lib"
+    )
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/electron-cash help >/dev/null
+  '';
+
+  meta = with lib; {
+    description = "Bitcoin Cash SPV Wallet";
+    mainProgram = "electron-cash";
+    longDescription = ''
+      An easy-to-use Bitcoin Cash client featuring wallets generated from
+      mnemonic seeds (in addition to other, more advanced, wallet options)
+      and the ability to perform transactions without downloading a copy
+      of the blockchain.
+    '';
+    homepage = "https://www.electroncash.org/";
+    platforms = platforms.unix;
+    maintainers = with maintainers; [
+      lassulus
+      nyanloutre
+      oxalica
+    ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c740e1a8bfa3..3e392367f21c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13255,8 +13255,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) AppKit;
   };
 
-  electron-cash = libsForQt5.callPackage ../applications/misc/electron-cash { };
-
   electrum = libsForQt5.callPackage ../applications/misc/electrum { };
 
   electrum-grs = libsForQt5.callPackage ../applications/misc/electrum/grs.nix { };

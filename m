From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] electron-cash: move to by-name
Date: Fri, 01 Nov 2024 19:09:27 +0000
Message-ID: <352956.patch.76e30b05193f@nixpkgs.nixlore.dev>
In-Reply-To: <352956@nixpkgs.nixlore.dev>
References: <352956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352956/commits/76e30b05193f1d0d1627c2c6c7833c51cbf2a481
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/electron-cash/default.nix            | 108 ------------------
 pkgs/by-name/el/electron-cash/package.nix     | 107 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 107 insertions(+), 110 deletions(-)
 delete mode 100644 pkgs/applications/misc/electron-cash/default.nix
 create mode 100644 pkgs/by-name/el/electron-cash/package.nix

diff --git a/pkgs/applications/misc/electron-cash/default.nix b/pkgs/applications/misc/electron-cash/default.nix
deleted file mode 100644
index fe8a63c1156d..000000000000
--- a/pkgs/applications/misc/electron-cash/default.nix
+++ /dev/null
@@ -1,108 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  python3Packages,
-  wrapQtAppsHook,
-  secp256k1,
-  qtwayland,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "electron-cash";
-  version = "4.4.1";
-
-  src = fetchFromGitHub {
-    owner = "Electron-Cash";
-    repo = "Electron-Cash";
-    rev = "refs/tags/${version}";
-    sha256 = "sha256-4cKlDJRFHt+FQ1ycO1Jz/stdhj9omiLu2G2vk7WmsIc=";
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
-    substituteInPlace setup.py \
-      --replace-fail "(share_dir" "(\"share\""
-  '';
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    substituteInPlace $out/share/applications/electron-cash.desktop \
-      --replace-fail "Exec=electron-cash" "Exec=$out/bin/electron-cash"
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
-  meta = {
-    description = "Bitcoin Cash SPV Wallet";
-    mainProgram = "electron-cash";
-    longDescription = ''
-      An easy-to-use Bitcoin Cash client featuring wallets generated from
-      mnemonic seeds (in addition to other, more advanced, wallet options)
-      and the ability to perform transactions without downloading a copy
-      of the blockchain.
-    '';
-    homepage = "https://www.electroncash.org/";
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      lassulus
-      nyanloutre
-      oxalica
-    ];
-    license = lib.licenses.mit;
-  };
-}
diff --git a/pkgs/by-name/el/electron-cash/package.nix b/pkgs/by-name/el/electron-cash/package.nix
new file mode 100644
index 000000000000..7707a6d93dbb
--- /dev/null
+++ b/pkgs/by-name/el/electron-cash/package.nix
@@ -0,0 +1,107 @@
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
+  version = "4.4.1";
+
+  src = fetchFromGitHub {
+    owner = "Electron-Cash";
+    repo = "Electron-Cash";
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-4cKlDJRFHt+FQ1ycO1Jz/stdhj9omiLu2G2vk7WmsIc=";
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
+    substituteInPlace setup.py \
+      --replace-fail "(share_dir" "(\"share\""
+  '';
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace $out/share/applications/electron-cash.desktop \
+      --replace-fail "Exec=electron-cash" "Exec=$out/bin/electron-cash"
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
+  meta = {
+    description = "Bitcoin Cash SPV Wallet";
+    mainProgram = "electron-cash";
+    longDescription = ''
+      An easy-to-use Bitcoin Cash client featuring wallets generated from
+      mnemonic seeds (in addition to other, more advanced, wallet options)
+      and the ability to perform transactions without downloading a copy
+      of the blockchain.
+    '';
+    homepage = "https://www.electroncash.org/";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      lassulus
+      nyanloutre
+      oxalica
+    ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a166b3ed1e52..5ce4c69aa767 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28610,8 +28610,6 @@ with pkgs;
 
   oed = callPackage ../applications/editors/oed { };
 
-  electron-cash = libsForQt5.callPackage ../applications/misc/electron-cash { };
-
   electrum = libsForQt5.callPackage ../applications/misc/electrum { };
 
   electrum-grs = libsForQt5.callPackage ../applications/misc/electrum/grs.nix { };

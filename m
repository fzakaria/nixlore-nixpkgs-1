From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nrfutil: drop
Date: Wed, 17 Jul 2024 15:13:02 +0000
Message-ID: <327945.patch.6a3eb966a433@nixpkgs.nixlore.dev>
In-Reply-To: <327945@nixpkgs.nixlore.dev>
References: <327945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327945/commits/6a3eb966a43346b5b5f21f62a54a0daa165d8401
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/nrfutil/default.nix            | 55 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 2 files changed, 57 deletions(-)
 delete mode 100644 pkgs/development/tools/misc/nrfutil/default.nix

diff --git a/pkgs/development/tools/misc/nrfutil/default.nix b/pkgs/development/tools/misc/nrfutil/default.nix
deleted file mode 100644
index 0249c098de5c..000000000000
--- a/pkgs/development/tools/misc/nrfutil/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "nrfutil";
-  version = "6.1.7";
-
-  src = fetchFromGitHub {
-    owner = "NordicSemiconductor";
-    repo = "pc-nrfutil";
-    rev = "refs/tags/v${version}";
-    sha256 = "sha256-WiXqeQObhXszDcLxJN8ABd2ZkxsOUvtZQSVP8cYlT2M=";
-  };
-
-  propagatedBuildInputs = with python3.pkgs; [
-    click
-    crcmod
-    ecdsa
-    libusb1
-    intelhex
-    pc-ble-driver-py
-    piccata
-    protobuf
-    pyserial
-    pyspinel
-    pyyaml
-    tqdm
-  ];
-
-  nativeCheckInputs = with python3.pkgs; [
-    behave
-    pytestCheckHook
-  ];
-
-  # Workaround: pythonRelaxDepsHook doesn't work for this.
-  postPatch = ''
-    mkdir test-reports
-    substituteInPlace requirements.txt \
-      --replace "libusb1==1.9.3" "libusb1" \
-      --replace "protobuf >=3.17.3, < 4.0.0" "protobuf"
-    substituteInPlace nordicsemi/dfu/tests/test_signing.py \
-      --replace "self.assertEqual(expected_vk_pem, vk_pem)" ""
-  '';
-
-  meta = {
-    description = "Device Firmware Update tool for nRF chips";
-    homepage = "https://github.com/NordicSemiconductor/pc-nrfutil";
-    license = lib.licenses.unfreeRedistributable;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ gebner ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f5a5ece5be8..9b34b485fd56 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18310,8 +18310,6 @@ with pkgs;
 
   nrf5-sdk = callPackage ../development/libraries/nrf5-sdk { };
 
-  nrfutil = callPackage ../development/tools/misc/nrfutil { };
-
   obelisk = callPackage ../development/tools/ocaml/obelisk { menhir = ocamlPackages.menhir; };
 
   obuild = callPackage ../development/tools/ocaml/obuild { };

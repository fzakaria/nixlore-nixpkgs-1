From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.bip-utils: rename from bip_utils
Date: Thu, 12 Oct 2023 01:21:26 +0000
Message-ID: <260567.patch.bd116dc04933@nixpkgs.nixlore.dev>
In-Reply-To: <260567@nixpkgs.nixlore.dev>
References: <260567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260567/commits/bd116dc04933b8c54937a9f8a1a11d0e2b76c00b
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bip-utils/default.nix      | 56 +++++++++++++++++++
 .../python-modules/bip_utils/default.nix      | 56 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 58 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/development/python-modules/bip-utils/default.nix
 delete mode 100644 pkgs/development/python-modules/bip_utils/default.nix

diff --git a/pkgs/development/python-modules/bip-utils/default.nix b/pkgs/development/python-modules/bip-utils/default.nix
new file mode 100644
index 000000000000..16786b2e0189
--- /dev/null
+++ b/pkgs/development/python-modules/bip-utils/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, ecdsa
+, coincurve
+, pynacl
+, crcmod
+, ed25519-blake2b
+, py-sr25519-bindings
+, cbor2
+, pycryptodome
+}:
+
+buildPythonPackage rec {
+  pname = "bip-utils";
+  version = "2.7.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "ebellocchia";
+    repo = "bip_utils";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-m7/CC5/T6qR2Ot4y5WQlzOAR0czz6XHCjJskES+2nns=";
+  };
+
+  postPatch = ''
+    substituteInPlace requirements.txt \
+      --replace "coincurve>=15.0.1,<18.0.0" "coincurve"
+  '';
+
+  propagatedBuildInputs = [
+    ecdsa
+    cbor2
+    pynacl
+    coincurve
+    crcmod
+    ed25519-blake2b
+    py-sr25519-bindings
+    pycryptodome
+  ];
+
+  pythonImportsCheck = [
+    "bip_utils"
+  ];
+
+  meta = with lib; {
+    description = "Implementation of BIP39, BIP32, BIP44, BIP49 and BIP84 for wallet seeds, keys and addresses generation";
+    homepage = "https://github.com/ebellocchia/bip_utils";
+    changelog = "https://github.com/ebellocchia/bip_utils/blob/v${version}/CHANGELOG.md";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ prusnak stargate01 ];
+  };
+}
diff --git a/pkgs/development/python-modules/bip_utils/default.nix b/pkgs/development/python-modules/bip_utils/default.nix
deleted file mode 100644
index 16786b2e0189..000000000000
--- a/pkgs/development/python-modules/bip_utils/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, pythonOlder
-, ecdsa
-, coincurve
-, pynacl
-, crcmod
-, ed25519-blake2b
-, py-sr25519-bindings
-, cbor2
-, pycryptodome
-}:
-
-buildPythonPackage rec {
-  pname = "bip-utils";
-  version = "2.7.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.6";
-
-  src = fetchFromGitHub {
-    owner = "ebellocchia";
-    repo = "bip_utils";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-m7/CC5/T6qR2Ot4y5WQlzOAR0czz6XHCjJskES+2nns=";
-  };
-
-  postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace "coincurve>=15.0.1,<18.0.0" "coincurve"
-  '';
-
-  propagatedBuildInputs = [
-    ecdsa
-    cbor2
-    pynacl
-    coincurve
-    crcmod
-    ed25519-blake2b
-    py-sr25519-bindings
-    pycryptodome
-  ];
-
-  pythonImportsCheck = [
-    "bip_utils"
-  ];
-
-  meta = with lib; {
-    description = "Implementation of BIP39, BIP32, BIP44, BIP49 and BIP84 for wallet seeds, keys and addresses generation";
-    homepage = "https://github.com/ebellocchia/bip_utils";
-    changelog = "https://github.com/ebellocchia/bip_utils/blob/v${version}/CHANGELOG.md";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ prusnak stargate01 ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 74e3d05a3bb2..983bec0049ba 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -57,6 +57,7 @@ mapAliases ({
   backports_unittest-mock = throw "backports_unittest-mock has been removed, since we no longer need to backport to python3.2"; # added 2023-07-28
   backports_weakref = throw "backports_weakref has been removed, since we no longer need to backport to python3.3"; # added 2023-07-28
   bedup = throw "bedup was removed because it was broken and abandoned upstream"; # added 2023-02-04
+  bip_utils = bip-utils; # 2023-10-08
   bitcoin-price-api = throw "bitcoin-price-api has been removed, it was using setuptools 2to3 translation feautre, which has been removed in setuptools 58"; # added 2022-02-15
   BlinkStick = blinkstick; # added 2023-02-19
   blockdiagcontrib-cisco = throw "blockdiagcontrib-cisco is not compatible with blockdiag 2.0.0 and has been removed."; # added 2020-11-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8768daa8771e..619fd9ef09e6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1434,7 +1434,7 @@ self: super: with self; {
 
   biplist = callPackage ../development/python-modules/biplist { };
 
-  bip_utils = callPackage ../development/python-modules/bip_utils { };
+  bip-utils = callPackage ../development/python-modules/bip-utils { };
 
   bitarray = callPackage ../development/python-modules/bitarray { };
 

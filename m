From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuradioPackages.lora_sdr: init at unstable-2025-01-09
Date: Tue, 04 Feb 2025 11:06:48 +0000
Message-ID: <379322.patch.0cd771bf3676@nixpkgs.nixlore.dev>
In-Reply-To: <379322@nixpkgs.nixlore.dev>
References: <379322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379322/commits/0cd771bf3676656ab9e0097f28cbc9d5b8a63ced
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnuradio-modules/lora_sdr/default.nix     | 61 +++++++++++++++++++
 pkgs/top-level/gnuradio-packages.nix          |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/gnuradio-modules/lora_sdr/default.nix

diff --git a/pkgs/development/gnuradio-modules/lora_sdr/default.nix b/pkgs/development/gnuradio-modules/lora_sdr/default.nix
new file mode 100644
index 000000000000..b980ad665800
--- /dev/null
+++ b/pkgs/development/gnuradio-modules/lora_sdr/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  mkDerivation,
+  fetchFromGitHub,
+  gnuradio,
+  cmake,
+  pkg-config,
+  logLib,
+  mpir,
+  gmp,
+  boost,
+  python,
+  gnuradioOlder,
+}:
+
+mkDerivation {
+  pname = "gr-lora_sdr";
+  version = "unstable-2025-01-09";
+
+  src = fetchFromGitHub {
+    owner = "tapparelj";
+    repo = "gr-lora_sdr";
+    rev = "9befbad3e6120529918acf1a742e25465f6b95e4";
+    hash = "sha256-9oBdzoS2aWWXmiUk5rI0gG3g+BJqUDgMu3/PmZSUkuU=";
+  };
+  disabled = gnuradioOlder "3.10";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs =
+    [
+      logLib
+      mpir
+      gmp
+      boost
+    ]
+    ++ lib.optionals (gnuradio.hasFeature "python-support") [
+      python.pkgs.pybind11
+      python.pkgs.numpy
+    ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_PYTHON" (gnuradio.hasFeature "python-support"))
+  ];
+
+  meta = {
+    description = "Fully-functional GNU Radio software-defined radio (SDR) implementation of a LoRa transceiver";
+    homepage = "https://www.epfl.ch/labs/tcl/resources-and-sw/lora-phy/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ chuangzhu ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/gnuradio-packages.nix b/pkgs/top-level/gnuradio-packages.nix
index 1ff582919683..a1c0533002a5 100644
--- a/pkgs/top-level/gnuradio-packages.nix
+++ b/pkgs/top-level/gnuradio-packages.nix
@@ -37,6 +37,8 @@ in {
 
   bladeRF = callPackage ../development/gnuradio-modules/bladeRF/default.nix { };
 
+  lora_sdr = callPackage ../development/gnuradio-modules/lora_sdr/default.nix { };
+
   osmosdr = callPackage ../development/gnuradio-modules/osmosdr/default.nix { };
 
   fosphor = callPackage ../development/gnuradio-modules/fosphor/default.nix { };

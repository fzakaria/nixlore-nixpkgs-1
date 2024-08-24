From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/23] esp-idf: get metadata
Date: Sat, 24 Aug 2024 11:26:43 +0000
Message-ID: <336992.patch.40e86f85c34e@nixpkgs.nixlore.dev>
In-Reply-To: <336992@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992/commits/40e86f85c34ea649afbe538ec3f9ba85d092541e
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/esp-idf/source-info.json | 325 +++++++++++++++++++++++
 pkgs/by-name/es/esp-idf/tools.jq         |  28 ++
 pkgs/by-name/es/esp-idf/update.sh        |  23 ++
 3 files changed, 376 insertions(+)
 create mode 100644 pkgs/by-name/es/esp-idf/source-info.json
 create mode 100644 pkgs/by-name/es/esp-idf/tools.jq
 create mode 100755 pkgs/by-name/es/esp-idf/update.sh

diff --git a/pkgs/by-name/es/esp-idf/source-info.json b/pkgs/by-name/es/esp-idf/source-info.json
new file mode 100644
index 000000000000..4cff79b0f939
--- /dev/null
+++ b/pkgs/by-name/es/esp-idf/source-info.json
@@ -0,0 +1,325 @@
+{
+  "version": "5.3",
+  "url": "https://github.com/espressif/esp-idf/releases/download/v5.3/esp-idf-v5.3.zip",
+  "hash": "sha256-MM+OQLiMXBSZARPVjN/BXacjFded7oeF1e2B0nONBZk=",
+  "tools": {
+    "any": {
+      "esp-rom-elfs": {
+        "pname": "esp-rom-elfs",
+        "name": "esp-rom-elfs-20240305.tar.gz",
+        "version": "20240305",
+        "url": "https://github.com/espressif/esp-rom-elfs/releases/download/20240305/esp-rom-elfs-20240305.tar.gz",
+        "sha256": "a26609b415710f0163d785850c769752717004059c129c472e9a0cbd54e0422c"
+      }
+    },
+    "aarch64-darwin": {
+      "xtensa-esp-elf-gdb": {
+        "pname": "xtensa-esp-elf-gdb",
+        "name": "xtensa-esp-elf-gdb-14.2_20240403-aarch64-apple-darwin21.1.tar.gz",
+        "version": "14.2_20240403",
+        "url": "https://github.com/espressif/binutils-gdb/releases/download/esp-gdb-v14.2_20240403/xtensa-esp-elf-gdb-14.2_20240403-aarch64-apple-darwin21.1.tar.gz",
+        "sha256": "ea757c6bf8c25238f6d2fdcc6bbab25a1b00608a0f9e19b7ddd2f37ddbdc3fb1"
+      },
+      "riscv32-esp-elf-gdb": {
+        "pname": "riscv32-esp-elf-gdb",
+        "name": "riscv32-esp-elf-gdb-14.2_20240403-aarch64-apple-darwin21.1.tar.gz",
+        "version": "14.2_20240403",
+        "url": "https://github.com/espressif/binutils-gdb/releases/download/esp-gdb-v14.2_20240403/riscv32-esp-elf-gdb-14.2_20240403-aarch64-apple-darwin21.1.tar.gz",
+        "sha256": "d88b6116e86456c8480ce9bc95aed375a35c0d091f1da0a53b86be0e6ef3d320"
+      },
+      "xtensa-esp-elf": {
+        "pname": "xtensa-esp-elf",
+        "name": "xtensa-esp-elf-13.2.0_20240530-aarch64-apple-darwin.tar.xz",
+        "version": "13.2.0_20240530",
+        "url": "https://github.com/espressif/crosstool-NG/releases/download/esp-13.2.0_20240530/xtensa-esp-elf-13.2.0_20240530-aarch64-apple-darwin.tar.xz",
+        "sha256": "d967e49a64f823e18fbae273efb1b094ac55e2207aa21fd3947c9d59f999f47e"
+      },
+      "esp-clang": {
+        "pname": "esp-clang",
+        "name": "llvm-esp-16.0.0-20230516-macos-arm64.tar.xz",
+        "version": "16.0.0-20230516",
+        "url": "https://github.com/espressif/llvm-project/releases/download/esp-16.0.0-20230516/llvm-esp-16.0.0-20230516-macos-arm64.tar.xz",
+        "sha256": "ed5621396dc3e48413e14e8b6caed8e2993e7f2ab5fca1410081f40c940a1060"
+      },
+      "riscv32-esp-elf": {
+        "pname": "riscv32-esp-elf",
+        "name": "riscv32-esp-elf-13.2.0_20240530-aarch64-apple-darwin.tar.xz",
+        "version": "13.2.0_20240530",
+        "url": "https://github.com/espressif/crosstool-NG/releases/download/esp-13.2.0_20240530/riscv32-esp-elf-13.2.0_20240530-aarch64-apple-darwin.tar.xz",
+        "sha256": "230628fcf464ca8856c82c55514e40a8919e97fbc5e66b7165ca42c9653d2302"
+      },
+      "esp32ulp-elf": {
+        "pname": "esp32ulp-elf",
+        "name": "esp32ulp-elf-2.38_20240113-macos-arm64.tar.gz",
+        "version": "2.38_20240113",
+        "url": "https://github.com/espressif/binutils-gdb/releases/download/esp32ulp-elf-2.38_20240113/esp32ulp-elf-2.38_20240113-macos-arm64.tar.gz",
+        "sha256": "e3a4dfea043e2bce8cd00b3a0b260a59249fa61ca5931bf02f18a3d43c18deb4"
+      },
+      "cmake": {
+        "pname": "cmake",
+        "name": "cmake-3.24.0-macos-universal.tar.gz",
+        "version": "3.24.0",
+        "url": "https://github.com/Kitware/CMake/releases/download/v3.24.0/cmake-3.24.0-macos-universal.tar.gz",
+        "sha256": "3e0cca74a56d9027dabb845a5a26e42ef8e8b33beb1655d6a724187a345145e4"
+      },
+      "openocd-esp32": {
+        "pname": "openocd-esp32",
+        "name": "openocd-esp32-macos-arm64-0.12.0-esp32-20240318.tar.gz",
+        "version": "0.12.0-esp32-20240318",
+        "url": "https://github.com/espressif/openocd-esp32/releases/download/v0.12.0-esp32-20240318/openocd-esp32-macos-arm64-0.12.0-esp32-20240318.tar.gz",
+        "sha256": "534ec925ae6e35e869e4e4e6e4d2c4a1eb081f97ebcc2dd5efdc52d12f4c2f86"
+      },
+      "ninja": {
+        "pname": "ninja",
+        "name": "ninja-mac.zip",
+        "version": "1.11.1",
+        "url": "https://github.com/ninja-build/ninja/releases/download/v1.11.1/ninja-mac.zip",
+        "sha256": "482ecb23c59ae3d4f158029112de172dd96bb0e97549c4b1ca32d8fad11f873e"
+      },
+      "qemu-xtensa": {
+        "pname": "qemu-xtensa",
+        "name": "qemu-xtensa-softmmu-esp_develop_8.2.0_20240122-aarch64-apple-darwin.tar.xz",
+        "version": "8.2.0-20240122",
+        "url": "https://github.com/espressif/qemu/releases/download/esp-develop-8.2.0-20240122/qemu-xtensa-softmmu-esp_develop_8.2.0_20240122-aarch64-apple-darwin.tar.xz",
+        "sha256": "9134f6dc653c6dd556a6c9c2d80b9eca0c437a8f625e994f9285aadf7b2e7d6f"
+      },
+      "qemu-riscv32": {
+        "pname": "qemu-riscv32",
+        "name": "qemu-riscv32-softmmu-esp_develop_8.2.0_20240122-aarch64-apple-darwin.tar.xz",
+        "version": "8.2.0-20240122",
+        "url": "https://github.com/espressif/qemu/releases/download/esp-develop-8.2.0-20240122/qemu-riscv32-softmmu-esp_develop_8.2.0_20240122-aarch64-apple-darwin.tar.xz",
+        "sha256": "b3f23e294cf325f92e5e8948583cc985d55d5d2ba3d79c04c9d09f080b62954d"
+      }
+    },
+    "aarch64-linux": {
+      "xtensa-esp-elf-gdb": {
+        "pname": "xtensa-esp-elf-gdb",
+        "name": "xtensa-esp-elf-gdb-14.2_20240403-aarch64-linux-gnu.tar.gz",
+        "version": "14.2_20240403",
+        "url": "https://github.com/espressif/binutils-gdb/releases/download/esp-gdb-v14.2_20240403/xtensa-esp-elf-gdb-14.2_20240403-aarch64-linux-gnu.tar.gz",
+        "sha256": "bdabc3217994815fc311c4e16e588b78f6596b5ad4ffa46c80b40e982cfb1e66"
+      },
+      "riscv32-esp-elf-gdb": {
+        "pname": "riscv32-esp-elf-gdb",
+        "name": "riscv32-esp-elf-gdb-14.2_20240403-aarch64-linux-gnu.tar.gz",
+        "version": "14.2_20240403",
+        "url": "https://github.com/espressif/binutils-gdb/releases/download/esp-gdb-v14.2_20240403/riscv32-esp-elf-gdb-14.2_20240403-aarch64-linux-gnu.tar.gz",
+        "sha256": "ba10f2866c61410b88c65957274280b1a62e3bed05131654ed9b6758efe18e55"
+      },
+      "xtensa-esp-elf": {
+        "pname": "xtensa-esp-elf",
+        "name": "xtensa-esp-elf-13.2.0_20240530-aarch64-linux-gnu.tar.xz",
+        "version": "13.2.0_20240530",
+        "url": "https://github.com/espressif/crosstool-NG/releases/download/esp-13.2.0_20240530/xtensa-esp-elf-13.2.0_20240530-aarch64-linux-gnu.tar.xz",
+        "sha256": "cfe55b92b4baeaa4309a948ba65e2adfc2d17a542c64856e36650869b419574a"
+      },
+      "esp-clang": {
+        "pname": "esp-clang",
+        "name": "llvm-esp-16.0.0-20230516-linux-arm64.tar.xz",
+        "version": "16.0.0-20230516",
+        "url": "https://github.com/espressif/llvm-project/releases/download/esp-16.0.0-20230516/llvm-esp-16.0.0-20230516-linux-arm64.tar.xz",
+        "sha256": "4b115af6ddd04a9bffc1908fc05837998ee71d450891d741c446186f2aa9b961"
+      },
+      "riscv32-esp-elf": {
+        "pname": "riscv32-esp-elf",
+        "name": "riscv32-esp-elf-13.2.0_20240530-aarch64-linux-gnu.tar.xz",
+        "version": "13.2.0_20240530",
+        "url": "https://github.com/espressif/crosstool-NG/releases/download/esp-13.2.0_20240530/riscv32-esp-elf-13.2.0_20240530-aarch64-linux-gnu.tar.xz",
+        "sha256": "276351b883a53e81b695d858be74114a8b627bbe4fc9c69ef46a7127ab143680"
+      },
+      "esp32ulp-elf": {
+        "pname": "esp32ulp-elf",
+        "name": "esp32ulp-elf-2.38_20240113-linux-arm64.tar.gz",
+        "version": "2.38_20240113",
+        "url": "https://github.com/espressif/binutils-gdb/releases/download/esp32ulp-elf-2.38_20240113/esp32ulp-elf-2.38_20240113-linux-arm64.tar.gz",
+        "sha256": "ecce0788ce1000e5c669c5adaf2fd5bf7f9bf96dcdbd3555d1d9ce4dcb311038"
+      },
+      "cmake": {
+        "pname": "cmake",
+        "name": "cmake-3.24.0-linux-aarch64.tar.gz",
+        "version": "3.24.0",
+        "url": "https://github.com/Kitware/CMake/releases/download/v3.24.0/cmake-3.24.0-linux-aarch64.tar.gz",
+        "sha256": "50c3b8e9d3a3cde850dd1ea143df9d1ae546cbc5e74dc6d223eefc1979189651"
+      },
+      "openocd-esp32": {
+        "pname": "openocd-esp32",
+        "name": "openocd-esp32-linux-arm64-0.12.0-esp32-20240318.tar.gz",
+        "version": "0.12.0-esp32-20240318",
+        "url": "https://github.com/espressif/openocd-esp32/releases/download/v0.12.0-esp32-20240318/openocd-esp32-linux-arm64-0.12.0-esp32-20240318.tar.gz",
+        "sha256": "9b97a37aa2cab94424a778c25c0b4aa0f90d6ef9cda764a1d9289d061305f4b7"
+      },
+      "qemu-xtensa": {
+        "pname": "qemu-xtensa",
+        "name": "qemu-xtensa-softmmu-esp_develop_8.2.0_20240122-aarch64-linux-gnu.tar.xz",
+        "version": "8.2.0-20240122",
+        "url": "https://github.com/espressif/qemu/releases/download/esp-develop-8.2.0-20240122/qemu-xtensa-softmmu-esp_develop_8.2.0_20240122-aarch64-linux-gnu.tar.xz",
+        "sha256": "77c83f2772f7d9b0c770722c2cebf3625d21d8eddbccfea6816f3d8f4982ea86"
+      },
+      "qemu-riscv32": {
+        "pname": "qemu-riscv32",
+        "name": "qemu-riscv32-softmmu-esp_develop_8.2.0_20240122-aarch64-linux-gnu.tar.xz",
+        "version": "8.2.0-20240122",
+        "url": "https://github.com/espressif/qemu/releases/download/esp-develop-8.2.0-20240122/qemu-riscv32-softmmu-esp_develop_8.2.0_20240122-aarch64-linux-gnu.tar.xz",
+        "sha256": "4089f7958f753779e5b4c93fe2469d62850a1f209b0bda8b75d55fe4a61ca39b"
+      }
+    },
+    "x86_64-darwin": {
+      "xtensa-esp-elf-gdb": {
+        "pname": "xtensa-esp-elf-gdb",
+        "name": "xtensa-esp-elf-gdb-14.2_20240403-x86_64-apple-darwin14.tar.gz",
+        "version": "14.2_20240403",
+        "url": "https://github.com/espressif/binutils-gdb/releases/download/esp-gdb-v14.2_20240403/xtensa-esp-elf-gdb-14.2_20240403-x86_64-apple-darwin14.tar.gz",
+        "sha256": "023e74b3fda793da4bc0509b02de776ee0dad6efaaac17bef5916fb7dc9c26b9"
+      },
+      "riscv32-esp-elf-gdb": {
+        "pname": "riscv32-esp-elf-gdb",
+        "name": "riscv32-esp-elf-gdb-14.2_20240403-x86_64-apple-darwin14.tar.gz",
+        "version": "14.2_20240403",
+        "url": "https://github.com/espressif/binutils-gdb/releases/download/esp-gdb-v14.2_20240403/riscv32-esp-elf-gdb-14.2_20240403-x86_64-apple-darwin14.tar.gz",
+        "sha256": "8f6bda832d70dad5860a639d55aba4237bd10cbac9f4822db1eece97357b34a9"
+      },
+      "xtensa-esp-elf": {
+        "pname": "xtensa-esp-elf",
+        "name": "xtensa-esp-elf-13.2.0_20240530-x86_64-apple-darwin.tar.xz",
+        "version": "13.2.0_20240530",
+        "url": "https://github.com/espressif/crosstool-NG/releases/download/esp-13.2.0_20240530/xtensa-esp-elf-13.2.0_20240530-x86_64-apple-darwin.tar.xz",
+        "sha256": "39ee7df749f4ceb93624d73627688d5b86269a7429022f986f2940499936aacd"
+      },
+      "esp-clang": {
+        "pname": "esp-clang",
+        "name": "llvm-esp-16.0.0-20230516-macos.tar.xz",
+        "version": "16.0.0-20230516",
+        "url": "https://github.com/espressif/llvm-project/releases/download/esp-16.0.0-20230516/llvm-esp-16.0.0-20230516-macos.tar.xz",
+        "sha256": "d9824acafd3e7b1d17ace084243b82a95bbdcb149a26b085bba487ab3d3716d7"
+      },
+      "riscv32-esp-elf": {
+        "pname": "riscv32-esp-elf",
+        "name": "riscv32-esp-elf-13.2.0_20240530-x86_64-apple-darwin.tar.xz",
+        "version": "13.2.0_20240530",
+        "url": "https://github.com/espressif/crosstool-NG/releases/download/esp-13.2.0_20240530/riscv32-esp-elf-13.2.0_20240530-x86_64-apple-darwin.tar.xz",
+        "sha256": "cfbf5deaba05bf217701c8ceab7396bb0c2ca95ab58e134d4b2e175b86c2fd6c"
+      },
+      "esp32ulp-elf": {
+        "pname": "esp32ulp-elf",
+        "name": "esp32ulp-elf-2.38_20240113-macos.tar.gz",
+        "version": "2.38_20240113",
+        "url": "https://github.com/espressif/binutils-gdb/releases/download/esp32ulp-elf-2.38_20240113/esp32ulp-elf-2.38_20240113-macos.tar.gz",
+        "sha256": "b2aeba8eaafdf156e9e30be928dde1f133b00eaf33802d96827ec544ac7c864c"
+      },
+      "cmake": {
+        "pname": "cmake",
+        "name": "cmake-3.24.0-macos-universal.tar.gz",
+        "version": "3.24.0",
+        "url": "https://github.com/Kitware/CMake/releases/download/v3.24.0/cmake-3.24.0-macos-universal.tar.gz",
+        "sha256": "3e0cca74a56d9027dabb845a5a26e42ef8e8b33beb1655d6a724187a345145e4"
+      },
+      "openocd-esp32": {
+        "pname": "openocd-esp32",
+        "name": "openocd-esp32-macos-0.12.0-esp32-20240318.tar.gz",
+        "version": "0.12.0-esp32-20240318",
+        "url": "https://github.com/espressif/openocd-esp32/releases/download/v0.12.0-esp32-20240318/openocd-esp32-macos-0.12.0-esp32-20240318.tar.gz",
+        "sha256": "b16c3082c94df1079367c44d99f7a8605534cd48aabc18898e46e94a2c8c57e7"
+      },
+      "ninja": {
+        "pname": "ninja",
+        "name": "ninja-mac.zip",
+        "version": "1.11.1",
+        "url": "https://github.com/ninja-build/ninja/releases/download/v1.11.1/ninja-mac.zip",
+        "sha256": "482ecb23c59ae3d4f158029112de172dd96bb0e97549c4b1ca32d8fad11f873e"
+      },
+      "qemu-xtensa": {
+        "pname": "qemu-xtensa",
+        "name": "qemu-xtensa-softmmu-esp_develop_8.2.0_20240122-x86_64-apple-darwin.tar.xz",
+        "version": "8.2.0-20240122",
+        "url": "https://github.com/espressif/qemu/releases/download/esp-develop-8.2.0-20240122/qemu-xtensa-softmmu-esp_develop_8.2.0_20240122-x86_64-apple-darwin.tar.xz",
+        "sha256": "897126a12aeac1cc7d8e9a50626cdf0bc4812fd4bceb77b07ff4a81b86deaaa4"
+      },
+      "qemu-riscv32": {
+        "pname": "qemu-riscv32",
+        "name": "qemu-riscv32-softmmu-esp_develop_8.2.0_20240122-x86_64-apple-darwin.tar.xz",
+        "version": "8.2.0-20240122",
+        "url": "https://github.com/espressif/qemu/releases/download/esp-develop-8.2.0-20240122/qemu-riscv32-softmmu-esp_develop_8.2.0_20240122-x86_64-apple-darwin.tar.xz",
+        "sha256": "e9cc3c1344f6bf1ffa3748a4c59d88f9005c2689cc0583458cea35409a73c923"
+      }
+    },
+    "x86_64-linux": {
+      "xtensa-esp-elf-gdb": {
+        "pname": "xtensa-esp-elf-gdb",
+        "name": "xtensa-esp-elf-gdb-14.2_20240403-x86_64-linux-gnu.tar.gz",
+        "version": "14.2_20240403",
+        "url": "https://github.com/espressif/binutils-gdb/releases/download/esp-gdb-v14.2_20240403/xtensa-esp-elf-gdb-14.2_20240403-x86_64-linux-gnu.tar.gz",
+        "sha256": "9d68472d4cba5cf8c2b79d94f86f92c828e76a632bd1e6be5e7706e5b304d36e"
+      },
+      "riscv32-esp-elf-gdb": {
+        "pname": "riscv32-esp-elf-gdb",
+        "name": "riscv32-esp-elf-gdb-14.2_20240403-x86_64-linux-gnu.tar.gz",
+        "version": "14.2_20240403",
+        "url": "https://github.com/espressif/binutils-gdb/releases/download/esp-gdb-v14.2_20240403/riscv32-esp-elf-gdb-14.2_20240403-x86_64-linux-gnu.tar.gz",
+        "sha256": "ce004bc0bbd71b246800d2d13b239218b272a38bd528e316f21f1af2db8a4b13"
+      },
+      "xtensa-esp-elf": {
+        "pname": "xtensa-esp-elf",
+        "name": "xtensa-esp-elf-13.2.0_20240530-x86_64-linux-gnu.tar.xz",
+        "version": "13.2.0_20240530",
+        "url": "https://github.com/espressif/crosstool-NG/releases/download/esp-13.2.0_20240530/xtensa-esp-elf-13.2.0_20240530-x86_64-linux-gnu.tar.xz",
+        "sha256": "fcef03d87eac44c0dbee2bbee98443ed2fcf82720dcd8ebfe00640807b0f07c2"
+      },
+      "esp-clang": {
+        "pname": "esp-clang",
+        "name": "llvm-esp-16.0.0-20230516-linux-amd64.tar.xz",
+        "version": "16.0.0-20230516",
+        "url": "https://github.com/espressif/llvm-project/releases/download/esp-16.0.0-20230516/llvm-esp-16.0.0-20230516-linux-amd64.tar.xz",
+        "sha256": "3dbd8dd290913a93e8941da8a451ecd49f9798cc2d74bb9b63ef5cf5c4fee37f"
+      },
+      "riscv32-esp-elf": {
+        "pname": "riscv32-esp-elf",
+        "name": "riscv32-esp-elf-13.2.0_20240530-x86_64-linux-gnu.tar.xz",
+        "version": "13.2.0_20240530",
+        "url": "https://github.com/espressif/crosstool-NG/releases/download/esp-13.2.0_20240530/riscv32-esp-elf-13.2.0_20240530-x86_64-linux-gnu.tar.xz",
+        "sha256": "f69a491d2f42f63e119f9077da995f7743ea8e1bf6944166a42a312cf60728a8"
+      },
+      "esp32ulp-elf": {
+        "pname": "esp32ulp-elf",
+        "name": "esp32ulp-elf-2.38_20240113-linux-amd64.tar.gz",
+        "version": "2.38_20240113",
+        "url": "https://github.com/espressif/binutils-gdb/releases/download/esp32ulp-elf-2.38_20240113/esp32ulp-elf-2.38_20240113-linux-amd64.tar.gz",
+        "sha256": "d13a808365b78465fa6591636dfbbb9604d9d15a397c3d9cd22626d54828ac2c"
+      },
+      "cmake": {
+        "pname": "cmake",
+        "name": "cmake-3.24.0-linux-x86_64.tar.gz",
+        "version": "3.24.0",
+        "url": "https://github.com/Kitware/CMake/releases/download/v3.24.0/cmake-3.24.0-linux-x86_64.tar.gz",
+        "sha256": "726f88e6598523911e4bce9b059dc20b851aa77f97e4cc5573f4e42775a5c16f"
+      },
+      "openocd-esp32": {
+        "pname": "openocd-esp32",
+        "name": "openocd-esp32-linux-amd64-0.12.0-esp32-20240318.tar.gz",
+        "version": "0.12.0-esp32-20240318",
+        "url": "https://github.com/espressif/openocd-esp32/releases/download/v0.12.0-esp32-20240318/openocd-esp32-linux-amd64-0.12.0-esp32-20240318.tar.gz",
+        "sha256": "cf26c5cef4f6b04aa23cd2778675604e5a74a4ce4d8d17b854d05fbcb782d52c"
+      },
+      "ninja": {
+        "pname": "ninja",
+        "name": "ninja-linux.zip",
+        "version": "1.11.1",
+        "url": "https://github.com/ninja-build/ninja/releases/download/v1.11.1/ninja-linux.zip",
+        "sha256": "b901ba96e486dce377f9a070ed4ef3f79deb45f4ffe2938f8e7ddc69cfb3df77"
+      },
+      "qemu-xtensa": {
+        "pname": "qemu-xtensa",
+        "name": "qemu-xtensa-softmmu-esp_develop_8.2.0_20240122-x86_64-linux-gnu.tar.xz",
+        "version": "8.2.0-20240122",
+        "url": "https://github.com/espressif/qemu/releases/download/esp-develop-8.2.0-20240122/qemu-xtensa-softmmu-esp_develop_8.2.0_20240122-x86_64-linux-gnu.tar.xz",
+        "sha256": "e7c72ef5705ad1444d391711088c8717fc89f42e9bf6d1487f9c2a326b8cfa83"
+      },
+      "qemu-riscv32": {
+        "pname": "qemu-riscv32",
+        "name": "qemu-riscv32-softmmu-esp_develop_8.2.0_20240122-x86_64-linux-gnu.tar.xz",
+        "version": "8.2.0-20240122",
+        "url": "https://github.com/espressif/qemu/releases/download/esp-develop-8.2.0-20240122/qemu-riscv32-softmmu-esp_develop_8.2.0_20240122-x86_64-linux-gnu.tar.xz",
+        "sha256": "95ac86d7b53bf98b5ff19c33aa926189b849f5a0daf8f41e160bc86c5e31abd4"
+      }
+    }
+  }
+}
diff --git a/pkgs/by-name/es/esp-idf/tools.jq b/pkgs/by-name/es/esp-idf/tools.jq
new file mode 100644
index 000000000000..0ee85ce25dd5
--- /dev/null
+++ b/pkgs/by-name/es/esp-idf/tools.jq
@@ -0,0 +1,28 @@
+def parse(args):
+    map(args.data.versions[0][args.key] as $info
+        | select($info.url != null)
+        | {(.name): {
+            pname: .name,
+            name: $info.url
+                | split("/")[8],
+            version: $info.url
+                | split("/")[7]
+                | sub("^esp-"; "")
+                | sub("^gdb-"; "")
+                | sub("^develop-"; "")
+                | sub("^v"; "")
+                | sub("^esp32ulp-elf-"; ""),
+            url: $info.url,
+            sha256: $info.sha256,
+        }}
+        )
+    | add;
+
+.tools
+    | {
+        "any": parse({"data": ., "key": "any"}),
+        "aarch64-darwin": parse({"data": ., "key": "macos-arm64"}),
+        "aarch64-linux": parse({"data": ., "key": "linux-arm64"}),
+        "x86_64-darwin": parse({"data": ., "key": "macos"}),
+        "x86_64-linux": parse({"data": ., "key": "linux-amd64"}),
+    }
diff --git a/pkgs/by-name/es/esp-idf/update.sh b/pkgs/by-name/es/esp-idf/update.sh
new file mode 100755
index 000000000000..182e005cada7
--- /dev/null
+++ b/pkgs/by-name/es/esp-idf/update.sh
@@ -0,0 +1,23 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash --pure -p cacert curl jq nurl
+# shellcheck shell=bash
+
+set -euo pipefail
+
+# https://stackoverflow.com/a/246128/1368502
+SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
+
+info_json=$(curl -sSLf https://api.github.com/repos/espressif/esp-idf/releases)
+version=$(jq -r 'map(.tag_name) | sort | map(select(contains("-") | not))[-1]' <<< "$info_json")
+url=$(jq -r "map(select(.tag_name == \"$version\"))[0].assets[0].browser_download_url" <<< "$info_json")
+hash=$(nurl -H "$url")
+tools_json=$(curl -sSLf "https://raw.githubusercontent.com/espressif/esp-idf/$version/tools/tools.json")
+tools=$(jq -f "$SCRIPT_DIR/tools.jq" <<< "$tools_json")
+
+jq -n \
+    --arg version "${version/v}" \
+    --arg url "$url" \
+    --arg hash "$hash" \
+    --argjson tools "$tools" \
+    '$ARGS.named' \
+    | tee "$SCRIPT_DIR/source-info.json" 1>&2

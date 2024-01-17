From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu-esp32c3: init at 8.1.3-20231206
Date: Wed, 17 Jan 2024 12:27:10 +0000
Message-ID: <281539.patch.0eda746856fb@nixpkgs.nixlore.dev>
In-Reply-To: <281539@nixpkgs.nixlore.dev>
References: <281539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281539/commits/0eda746856fb3286e4d7e5dd30d0ebb88a6447e0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/qemu/qemu-esp32c3.nix      | 88 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/applications/virtualization/qemu/qemu-esp32c3.nix

diff --git a/pkgs/applications/virtualization/qemu/qemu-esp32c3.nix b/pkgs/applications/virtualization/qemu/qemu-esp32c3.nix
new file mode 100644
index 000000000000..91d18d66b384
--- /dev/null
+++ b/pkgs/applications/virtualization/qemu/qemu-esp32c3.nix
@@ -0,0 +1,88 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, fetchFromGitHub
+, qemu
+, libgcrypt
+}:
+let
+  keycodemapdb = fetchFromGitLab {
+    owner = "qemu-project";
+    repo = "keycodemapdb";
+    rev = "f5772a62ec52591ff6870b7e8ef32482371f22c6";
+    hash = "sha256-EQrnBAXQhllbVCHpOsgREzYGncMUPEIoWFGnjo+hrH4=";
+    fetchSubmodules = true;
+  };
+
+  berkeley-softfloat-3 = fetchFromGitLab {
+    owner = "qemu-project";
+    repo = "berkeley-softfloat-3";
+    rev = "b64af41c3276f97f0e181920400ee056b9c88037";
+    hash = "sha256-Yflpx+mjU8mD5biClNpdmon24EHg4aWBZszbOur5VEA=";
+    fetchSubmodules = true;
+  };
+
+  berkeley-testfloat-3 = fetchFromGitLab {
+    owner = "qemu-project";
+    repo = "berkeley-testfloat-3";
+    rev = "e7af9751d9f9fd3b47911f51a5cfd08af256a9ab";
+    hash = "sha256-inQAeYlmuiRtZm37xK9ypBltCJ+ycyvIeIYZK8a+RYU=";
+    fetchSubmodules = true;
+  };
+in
+
+qemu.overrideAttrs (oldAttrs: rec {
+  pname = "${oldAttrs.pname}-esp32c3";
+  version = "8.1.3-20231206";
+
+  src = fetchFromGitHub {
+    owner = "espressif";
+    repo = "qemu";
+    rev = "refs/tags/esp-develop-${version}";
+    sha256 = "sha256-9oC4xL/XRsttJ/qoUL32ZHkpYjQaDMLcm2FMw57svHg=";
+  };
+
+  buildInputs = oldAttrs.buildInputs ++ [ libgcrypt ];
+
+  postPatch = oldAttrs.postPatch + ''
+    # Correctly detect libgcrypt
+    sed -i "s/config-tool/auto/" meson.build
+
+    # Prefetch Meson subprojects
+    rm subprojects/keycodemapdb.wrap
+    ln -s ${keycodemapdb} subprojects/keycodemapdb
+
+    rm subprojects/berkeley-softfloat-3.wrap
+    cp -r ${berkeley-softfloat-3} subprojects/berkeley-softfloat-3
+    chmod a+w subprojects/berkeley-softfloat-3
+    cp subprojects/packagefiles/berkeley-softfloat-3/* subprojects/berkeley-softfloat-3
+
+    rm subprojects/berkeley-testfloat-3.wrap
+    cp -r ${berkeley-testfloat-3} subprojects/berkeley-testfloat-3
+    chmod a+w subprojects/berkeley-testfloat-3
+    cp subprojects/packagefiles/berkeley-testfloat-3/* subprojects/berkeley-testfloat-3
+  '';
+
+  # This patch is for 8.2.0 and doesn't fit on the fork
+  patches = builtins.filter (x: (x.name or "") != "9d5b42beb6978dc6219d5dc029c9d453c6b8d503.diff") oldAttrs.patches;
+
+  configureFlags = [
+    "--disable-strip" # We'll strip ourselves after separating debug info.
+    "--enable-tools"
+    "--localstatedir=/var"
+    "--sysconfdir=/etc"
+    "--cross-prefix=${stdenv.cc.targetPrefix}"
+    "--enable-linux-aio"
+    # Based on https://github.com/espressif/esp-toolchain-docs/tree/main/qemu/esp32c3
+    "--target-list=riscv32-softmmu"
+    "--enable-gcrypt"
+    "--enable-slirp"
+    "--enable-debug"
+    "--enable-sdl"
+    "--disable-strip"
+    "--disable-user"
+    "--disable-capstone"
+    "--disable-vnc"
+    "--disable-gtk"
+  ];
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e481a780c3ce..754efe0e18c2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34818,6 +34818,8 @@ with pkgs;
     inherit (darwin) sigtool;
   };
 
+  qemu-esp32c3 = callPackage ../applications/virtualization/qemu/qemu-esp32c3.nix { };
+
   qemu-utils = qemu.override {
     toolsOnly = true;
   };

From: "tebro" <git@tebro.simplelogin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nvtop: init at 3.2.0
Date: Wed, 14 May 2025 08:59:59 +0000
Message-ID: <406981.patch.da78841d8f29@nixpkgs.nixlore.dev>
In-Reply-To: <406981@nixpkgs.nixlore.dev>
References: <406981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406981/commits/da78841d8f295a569d2e23ac51dbb89251940806
X-GitHub-Login: Tebro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvtop/package.nix | 38 +++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/nv/nvtop/package.nix

diff --git a/pkgs/by-name/nv/nvtop/package.nix b/pkgs/by-name/nv/nvtop/package.nix
new file mode 100644
index 000000000000..5a0fdcf458b8
--- /dev/null
+++ b/pkgs/by-name/nv/nvtop/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  pkgs,
+  stdenv,
+}:
+stdenv.mkDerivation rec {
+  pname = "nvtop";
+  version = "3.2.0";
+
+  src = pkgs.fetchFromGitHub {
+    owner = "Syllo";
+    repo = "nvtop";
+    tag = "${version}";
+    hash = "sha256-8iChT55L2NSnHg8tLIry0rgi/4966MffShE0ib+2ywc=";
+  };
+
+  buildInputs = with pkgs; [
+    cmake
+    ncurses
+    systemd
+    udev
+    libdrm
+  ];
+
+  configurePhase = ''
+    mkdir -p build
+    mkdir $out
+    cd build
+    cmake .. -DNVIDIA_SUPPORT=ON -DAMDGPU_SUPPORT=ON -DINTEL_SUPPORT=ON -DCMAKE_INSTALL_PREFIX=$out
+  '';
+
+  meta = {
+    description = "GPU & Accelerator process monitoring for AMD, Apple, Huawei, Intel, NVIDIA and Qualcomm ";
+    homepage = "https://github.com/Syllo/nvtop";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ Tebro ];
+  };
+}

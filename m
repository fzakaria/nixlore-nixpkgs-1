From: "Erno Hopearuoho" <erno.hopearuoho@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SCALE: init at 1.0.0.0
Date: Wed, 17 Jul 2024 15:45:12 +0000
Message-ID: <327950.patch.a6cc4ceeffa1@nixpkgs.nixlore.dev>
In-Reply-To: <327950@nixpkgs.nixlore.dev>
References: <327950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327950/commits/a6cc4ceeffa1d80c56c1904b173fbf90ea915fde
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scale/package.nix | 54 +++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/sc/scale/package.nix

diff --git a/pkgs/by-name/sc/scale/package.nix b/pkgs/by-name/sc/scale/package.nix
new file mode 100644
index 000000000000..b195204b9ce8
--- /dev/null
+++ b/pkgs/by-name/sc/scale/package.nix
@@ -0,0 +1,54 @@
+{ lib, fetchurl, dpkg, stdenv, elfutils, libdrm, numactl, ncurses, autoPatchelfHook }:
+stdenv.mkDerivation rec {
+  name = "scale-${version}";
+  version = "1.0.0.0";
+
+  src = fetchurl {
+    url = "https://dist.scale-lang.com/scale-free-${version}-Ubuntu22.04.deb";
+    hash = "sha256-se05TgjlT/cWImaIramnihPX4y7NHPPnfy6Gax0dcHQ=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  buildInputs = [
+    dpkg
+    stdenv.cc.cc.lib # libstdc++.so.6
+    elfutils # libelf.so.1
+    libdrm # libdrm.so.2
+    numactl # libnuma.so.1
+    ncurses # libtinfo.so.6
+  ];
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+  autoPatchelfIgnoreMissingDeps = true;
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    pwd
+    dpkg-deb -x $src .
+    find .
+
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp -R opt/scale/* $out/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "SCALE - GPGPU programming toolkit that allows CUDA applications to be natively compiled for AMD GPUs.";
+    homepage = "https://scale-lang.com/";
+    license = lib.licenses.asl20;
+    maintainers = [
+      lib.maintainers.errnoh
+    ];
+  };
+}

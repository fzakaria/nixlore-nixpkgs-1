From: "CodeRadu" <47945947+CodeRadu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] flipperzero-toolchain: init at 39
Date: Tue, 11 Feb 2025 19:09:08 +0000
Message-ID: <381255.patch.a9c2521b79fd@nixpkgs.nixlore.dev>
In-Reply-To: <381255@nixpkgs.nixlore.dev>
References: <381255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381255/commits/a9c2521b79fd23df9ebf135ae3692459942c1203
X-GitHub-Login: CodeRadu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fl/flipperzero-toolchain/package.nix      | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/fl/flipperzero-toolchain/package.nix

diff --git a/pkgs/by-name/fl/flipperzero-toolchain/package.nix b/pkgs/by-name/fl/flipperzero-toolchain/package.nix
new file mode 100644
index 000000000000..d101a83d0339
--- /dev/null
+++ b/pkgs/by-name/fl/flipperzero-toolchain/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  libgcc,
+  libnsl,
+  libxcrypt,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "flipperzero-toolchain";
+  version = "39";
+
+  src = fetchurl {
+    url = "https://update.flipperzero.one/builds/toolchain/gcc-arm-none-eabi-12.3-x86_64-linux-flipper-${version}.tar.gz";
+    hash = "sha256-wETFkjP2b278+FSv/i1eCdutBNaHCdUTvHYLHZiJWFM=";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  buildInputs = [
+    libgcc
+    stdenv.cc.cc.lib # for libstdc++.so.6
+    libnsl
+    libxcrypt
+  ];
+
+  sourceRoot = ".";
+
+  shellHook = ''
+    export FBT_TOOLCHAIN_PATH=$out/opt/flipperzero-toolchain
+  '';
+
+  installPhase = ''
+    mkdir -p $out/opt/flipperzero-toolchain/toolchain/x86_64-linux
+    cp -r gcc-arm-none-eabi-12.3-x86_64-linux-flipper/* $out/opt/flipperzero-toolchain/toolchain/x86_64-linux
+    ln -sf ${libnsl}/lib/libnsl.so.3 $out/opt/flipperzero-toolchain/toolchain/x86_64-linux/lib/libnsl.so.2
+    ln -sf ${libxcrypt}/lib/libcrypt.so.2 $out/opt/flipperzero-toolchain/toolchain/x86_64-linux/lib/libcrypt.so.1
+    ln -sf $out/opt/flipperzero-toolchain/toolchain/x86_64-linux $out/opt/flipperzero-toolchain/toolchain/current
+  '';
+
+  meta = {
+    description = "Toolchain for the flipperzero";
+    homepage = "https://github.com/flipperdevices/flipperzero-toolchain";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ CodeRadu ];
+    platforms = lib.platforms.linux;
+  };
+}

From: "Vincent Fischer" <fischervincent98@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] storm-eigen: init at 3.4.1-alpha
Date: Tue, 24 Jun 2025 13:51:55 +0000
Message-ID: <419571.patch.def474b5b9e8@nixpkgs.nixlore.dev>
In-Reply-To: <419571@nixpkgs.nixlore.dev>
References: <419571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419571/commits/def474b5b9e8c8303c87c94fab60dc2347ddbbde
X-GitHub-Login: astrobeastie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eigen with patches to make it compatible with the storm model checker.
---
 pkgs/by-name/st/storm-eigen/package.nix | 39 +++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/st/storm-eigen/package.nix

diff --git a/pkgs/by-name/st/storm-eigen/package.nix b/pkgs/by-name/st/storm-eigen/package.nix
new file mode 100644
index 000000000000..5a56caa4359b
--- /dev/null
+++ b/pkgs/by-name/st/storm-eigen/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  eigen,
+  fetchpatch,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "storm-eigen";
+  version = "3.4.1-alpha";
+
+  src = eigen.src;
+
+  patches = [
+    (fetchpatch {
+      name = "eigen341alpha.patch";
+      url = "https://raw.githubusercontent.com/moves-rwth/storm/c7448a2ee1c4db5d4bd892995768fa790247511b/resources/3rdparty/patches/eigen341alpha.patch";
+      hash = "sha256-T/PrXGHxmGtZzUJxL3FgDIWh3ViuPRJtdzDs/M3L6eQ=";
+    })
+  ];
+
+  installPhase = ''
+    mkdir -p $out/include/eigen3
+    cp -r Eigen $out/include/eigen3/
+    cp -r unsupported $out/include/eigen3/
+  '';
+
+  meta = {
+    description = "Eigen library with patches for Storm probabilistic model checker";
+    homepage = "https://eigen.tuxfamily.org/";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = [ lib.maintainers.astrobeastie ];
+    platforms = lib.platforms.all;
+    longDescription = ''
+      A patched version of the Eigen C++ template library for linear algebra
+      specifically modified for compatibility with the Storm probabilistic model checker.
+    '';
+  };
+})

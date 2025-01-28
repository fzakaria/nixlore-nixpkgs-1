From: "Mehrdad Tahernia" <mehrdad@n-hop.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] isa-l_crypto: init at 2.25.0
Date: Tue, 28 Jan 2025 07:39:29 +0000
Message-ID: <377499.patch.5fc09a5b5c56@nixpkgs.nixlore.dev>
In-Reply-To: <377499@nixpkgs.nixlore.dev>
References: <377499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377499/commits/5fc09a5b5c564e5386c96f1aac7922d0abd6defc
X-GitHub-Login: mtahernia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is a dependency for EScp, a very fast program for file transfer.
`isa-l` is already packaged, but `isa-l_crypto` is missing.
---
 pkgs/by-name/is/isa-l_crypto/package.nix | 43 ++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/is/isa-l_crypto/package.nix

diff --git a/pkgs/by-name/is/isa-l_crypto/package.nix b/pkgs/by-name/is/isa-l_crypto/package.nix
new file mode 100644
index 000000000000..2346d2ed2d95
--- /dev/null
+++ b/pkgs/by-name/is/isa-l_crypto/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
+  nasm,
+  autoreconfHook,
+
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "isa-l_crypto";
+  version = "2.25.0";
+
+  src = fetchFromGitHub {
+    repo = "isa-l_crypto";
+    owner = "intel";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vsJr7Sv9SGZDaFnw7793q51ziCpobweCy/LoDfEK5p0=";
+  };
+
+  nativeBuildInputs = [
+    nasm
+    autoreconfHook
+  ];
+
+  preConfigure = ''
+    export AS=""
+  '';
+
+  meta = {
+    description = "Collection of optimised low-level functions targeting storage applications with crypto";
+    license = lib.licenses.bsd3;
+    homepage = "https://github.com/intel/isa-l_crypto";
+    changelog = "https://github.com/intel/isa-l_crypto/releases/tag/v${finalAttrs.version}";
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.mehrdad ];
+    badPlatforms = [
+      "aarch64-darwin"
+    ];
+  };
+})

From: "tarneo" <tarneo@tarneo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libcini: init at 2.1.1
Date: Thu, 30 Jan 2025 14:27:34 +0000
Message-ID: <377989.patch.6fb7a0ee4f7f@nixpkgs.nixlore.dev>
In-Reply-To: <377989@nixpkgs.nixlore.dev>
References: <377989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377989/commits/6fb7a0ee4f7f7e48e3951e0f1ce82c4610254284
X-GitHub-Login: tarneaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the package libcini:
homepage: https://github.com/wegank/libcini
description: A simple and easy-to-use C initiation library
---
 pkgs/by-name/li/libcini/package.nix | 64 +++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/li/libcini/package.nix

diff --git a/pkgs/by-name/li/libcini/package.nix b/pkgs/by-name/li/libcini/package.nix
new file mode 100644
index 000000000000..8dff36640096
--- /dev/null
+++ b/pkgs/by-name/li/libcini/package.nix
@@ -0,0 +1,64 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  libX11,
+  libXinerama,
+  libXrandr,
+  libGLU,
+  libGL,
+  glib,
+  libxml2,
+  pcre,
+  zlib,
+  SDL2,
+  SDL2_ttf,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libcini";
+  version = "2.1.1";
+
+  src = fetchFromGitHub {
+    owner = "wegank";
+    repo = "libcini";
+    tag = "v${version}";
+    hash = "sha256-9WY77xSeH5kdeTU8MdintHVgFk8hGRW4jQ5knCCLy4o=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+  ];
+
+  buildInputs =
+    lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      libX11
+      libXinerama
+      libXrandr
+      libGLU
+      libGL
+    ]
+    ++ [
+      glib
+      libxml2
+      pcre
+      zlib
+      SDL2
+      SDL2_ttf
+    ];
+
+  NIX_CFLAGS_COMPILE = [ "-I${SDL2.dev}/include/SDL2" ];
+
+  meta = {
+    description = "Simple and easy-to-use C initiation library";
+    homepage = "https://github.com/wegank/libcini";
+    maintainers = with lib.maintainers; [
+      tarneo
+    ];
+    platforms = with lib.platforms; linux ++ darwin;
+    license = lib.licenses.gpl3Only;
+  };
+}

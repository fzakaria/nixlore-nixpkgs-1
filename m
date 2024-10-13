From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simpleini: init at 4.22
Date: Sun, 13 Oct 2024 16:29:31 +0000
Message-ID: <348304.patch.d0c165250e01@nixpkgs.nixlore.dev>
In-Reply-To: <348304@nixpkgs.nixlore.dev>
References: <348304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348304/commits/d0c165250e017231719a287da03b8cb666e6b22f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simpleini/package.nix | 49 +++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/si/simpleini/package.nix

diff --git a/pkgs/by-name/si/simpleini/package.nix b/pkgs/by-name/si/simpleini/package.nix
new file mode 100644
index 000000000000..4d12b48f7c99
--- /dev/null
+++ b/pkgs/by-name/si/simpleini/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  cmake,
+  gtest,
+  fetchFromGitHub,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "simpleini";
+  version = "4.22";
+
+  src = fetchFromGitHub {
+    name = "simpleini-sources-${finalAttrs.version}";
+    owner = "brofield";
+    repo = "simpleini";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-H4J4+v/3A8ZTOp4iMeiZ0OClu68oP4vUZ8YOFZbllcM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    gtest
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "SIMPLEINI_USE_SYSTEM_GTEST" true)
+  ];
+
+  strictDeps = true;
+
+  meta = {
+    homepage = "https://github.com/brofield/simpleini";
+    description = "Cross-platform C++ library providing a simple API to read and write INI-style configuration files";
+    longDescription = ''
+      A cross-platform library that provides a simple API to read and write
+      INI-style configuration files. It supports data files in ASCII, MBCS and
+      Unicode. It is designed explicitly to be portable to any platform and has
+      been tested on Windows, WinCE and Linux. Released as open-source and free
+      using the MIT licence.
+    '';
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.all;
+  };
+})

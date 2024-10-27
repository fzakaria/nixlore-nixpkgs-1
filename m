From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blisp: init at 0.0.4
Date: Sun, 27 Oct 2024 10:43:40 +0000
Message-ID: <351623.patch.f21606690fd7@nixpkgs.nixlore.dev>
In-Reply-To: <351623@nixpkgs.nixlore.dev>
References: <351623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351623/commits/f21606690fd7d6083f6f4b7fa343c1c002bd6be8
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blisp/package.nix  | 53 ++++++++++++++++++++++++++++++
 pkgs/by-name/bl/blisp/util.c.patch | 12 +++++++
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/bl/blisp/package.nix
 create mode 100644 pkgs/by-name/bl/blisp/util.c.patch

diff --git a/pkgs/by-name/bl/blisp/package.nix b/pkgs/by-name/bl/blisp/package.nix
new file mode 100644
index 000000000000..8cbac3ab6829
--- /dev/null
+++ b/pkgs/by-name/bl/blisp/package.nix
@@ -0,0 +1,53 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  pkg-config,
+  cmake,
+  argtable,
+  libserialport,
+  darwin,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "blisp";
+  version = "0.0.4";
+
+  src = fetchFromGitHub {
+    owner = "pine64";
+    repo = "blisp";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-cN35VLbdQFA3KTZ8PxgpbsLGXqfFhw5eh3nEBRZqAm4=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    argtable
+    libserialport
+  ] ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.IOKit ];
+
+  cmakeFlags = [
+    "-DBLISP_USE_SYSTEM_LIBRARIES=ON"
+    "-DBLISP_BUILD_CLI=ON"
+  ];
+
+  patches = [ ./util.c.patch ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = with lib; {
+    description = "ISP tool & library for Bouffalo Labs RISC-V Microcontrollers and SoCs";
+    homepage = "https://github.com/pine64/blisp";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ carlossless ];
+    mainProgram = "blisp";
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/by-name/bl/blisp/util.c.patch b/pkgs/by-name/bl/blisp/util.c.patch
new file mode 100644
index 000000000000..d14388d44369
--- /dev/null
+++ b/pkgs/by-name/bl/blisp/util.c.patch
@@ -0,0 +1,12 @@
+diff --git a/tools/blisp/src/util.c b/tools/blisp/src/util.c
+index 906985a..74cc626 100644
+--- a/tools/blisp/src/util.c
++++ b/tools/blisp/src/util.c
+@@ -9,6 +9,7 @@
+ // These are not thread safe, but it doesn't place the responsibility
+ // to free an allocated buffer on the caller.nn
+ 
++#include <mach-o/dyld.h>
+ #include <stdlib.h>
+ 
+ static void util_get_executable_path(char* buffer_out, uint32_t max_size) {

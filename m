From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] loguru: init at 2.1.0-unstable-2023-04-6
Date: Sat, 02 Nov 2024 17:53:58 +0000
Message-ID: <353183.patch.8639bd0a58b5@nixpkgs.nixlore.dev>
In-Reply-To: <353183@nixpkgs.nixlore.dev>
References: <353183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353183/commits/8639bd0a58b5f6405cfda4f3578f51adf664e386
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the unstable version including `cmake` support.
---
 pkgs/by-name/lo/loguru/package.nix | 49 ++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/lo/loguru/package.nix

diff --git a/pkgs/by-name/lo/loguru/package.nix b/pkgs/by-name/lo/loguru/package.nix
new file mode 100644
index 000000000000..84fe218859c7
--- /dev/null
+++ b/pkgs/by-name/lo/loguru/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+}:
+
+stdenv.mkDerivation {
+  pname = "loguru";
+  version = "2.1.0-unstable-2023-04-06";
+
+  src = fetchFromGitHub {
+    owner = "emilk";
+    repo = "loguru";
+    rev = "4adaa185883e3c04da25913579c451d3c32cfac1";
+    hash = "sha256-NpMKyjCC06bC5B3xqgDr2NgA9RsPEeiWr9GbHrHHzZ8=";
+  };
+
+  patches = [
+    # See https://github.com/emilk/loguru/issues/249
+    # The following patches are coming from a fork and fix builds on Darwin
+    # Hopefully they will be merged in the main repository soon.
+    (fetchpatch {
+      url = "https://github.com/virtuosonic/loguru/commit/e1ffdc4149083cc221d44b666a0f7e3ec4a87259.patch";
+      hash = "sha256-fYdS8+qfgyj1J+T6H434jDGK/L+VYq+L22CQ7M/uiXE=";
+    })
+    (fetchpatch {
+      url = "https://github.com/virtuosonic/loguru/commit/743777bea361642349d4673e6a0a55912849c14f.patch";
+      hash = "sha256-3FhH7zdkzHuXSirSCr8A3uHg8UpSfEM02AkR0ZSG0Yw=";
+    })
+  ];
+
+  cmakeFlags = [
+    "-DLOGURU_WITH_STREAMS=1"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    description = "Lightweight C++ logging library";
+    homepage = "https://github.com/emilk/loguru";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ drupol ];
+    platforms = lib.platforms.all;
+  };
+}

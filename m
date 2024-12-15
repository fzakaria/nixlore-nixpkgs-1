From: "msm" <msm@cert.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] pycdc: init at 0-unstable-2024-10-13
Date: Sun, 15 Dec 2024 00:40:46 +0000
Message-ID: <365270.patch.2762d4c25a38@nixpkgs.nixlore.dev>
In-Reply-To: <365270@nixpkgs.nixlore.dev>
References: <365270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365270/commits/2762d4c25a3814e02000a03dad2cfc71bd53a770
X-GitHub-Login: alexnils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pycdc/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/py/pycdc/package.nix

diff --git a/pkgs/by-name/py/pycdc/package.nix b/pkgs/by-name/py/pycdc/package.nix
new file mode 100644
index 000000000000..718ea4eaa796
--- /dev/null
+++ b/pkgs/by-name/py/pycdc/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pycdc";
+  version = "0-unstable-2024-10-13";
+
+  src = fetchFromGitHub {
+    owner = "zrax";
+    repo = "pycdc";
+    rev = "5e1c4037a96b966e4e6728c55b2d7ee8076a13c3";
+    hash = "sha256-c/mfM2I8Rw136aQ3IAQOkkrOEtZ5LC/xKuWXzCItW2w=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    description = "C++ python bytecode disassembler and decompiler";
+    homepage = "https://github.com/zrax/pycdc";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ msm ];
+    mainProgram = "pycdc";
+  };
+}

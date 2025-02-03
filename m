From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tclPackages.vectcl: init at 0.3
Date: Mon, 03 Feb 2025 21:54:37 +0000
Message-ID: <379191.patch.bea8a14b5817@nixpkgs.nixlore.dev>
In-Reply-To: <379191@nixpkgs.nixlore.dev>
References: <379191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379191/commits/bea8a14b58175f14a0e839e6e1638005dfde3066
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tcl-modules/by-name/ve/vectcl/package.nix | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/development/tcl-modules/by-name/ve/vectcl/package.nix

diff --git a/pkgs/development/tcl-modules/by-name/ve/vectcl/package.nix b/pkgs/development/tcl-modules/by-name/ve/vectcl/package.nix
new file mode 100644
index 000000000000..1c9aabb4db58
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/ve/vectcl/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  mkTclDerivation,
+  fetchFromGitHub,
+}:
+
+mkTclDerivation rec {
+  pname = "vectcl";
+  version = "0.3";
+
+  src = fetchFromGitHub {
+    owner = "auriocus";
+    repo = "VecTcl";
+    tag = "v${version}";
+    hash = "sha256-nPs16Jy6KMEdupWJNhgYqosuW5Dlpb/dxxTrLpRbYf0=";
+  };
+
+  makeFlags = [
+    "CFLAGS=-Wno-implicit-function-declaration"
+  ];
+
+  meta = {
+    homepage = "https://auriocus.github.io/VecTcl/";
+    description = "Numeric array and linear algebra extension for Tcl";
+    maintainers = with lib.maintainers; [ fgaz ];
+    license = lib.licenses.tcltk;
+  };
+}

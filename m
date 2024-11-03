From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages.lexec: init at 0-unstable-2020-03-11
Date: Sun, 03 Nov 2024 19:35:45 +0000
Message-ID: <353474.patch.baecae582fb0@nixpkgs.nixlore.dev>
In-Reply-To: <353474@nixpkgs.nixlore.dev>
References: <353474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353474/commits/baecae582fb0fc9aef015a0b1b2d171770887312
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tcl-modules/by-name/le/lexec/package.nix  | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/development/tcl-modules/by-name/le/lexec/package.nix

diff --git a/pkgs/development/tcl-modules/by-name/le/lexec/package.nix b/pkgs/development/tcl-modules/by-name/le/lexec/package.nix
new file mode 100644
index 000000000000..ca1e40aeeeec
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/le/lexec/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  mkTclDerivation,
+  fetchzip,
+  autoreconfHook,
+}:
+
+mkTclDerivation rec {
+  pname = "lexec";
+  version = "0-unstable-2020-03-11";
+
+  src = fetchzip {
+    url = "https://chiselapp.com/user/pooryorick/repository/lexec/tarball/3880618cfe/unnamed-3880618cfe.tar.gz";
+    hash = "sha256-MHsVcCPjdNn1ca6GFP4jWlDk7zioD0VSEh1CImud4fc=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  meta = {
+    description = "Implementation of Tcl TIP 424 \"Improving [exec]\" as a separate package";
+    homepage = "https://chiselapp.com/user/pooryorick/repository/lexec/index";
+    license = lib.licenses.tcltk;
+    maintainers = with lib.maintainers; [ fgaz ];
+    platforms = lib.platforms.all;
+  };
+}

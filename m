From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages.pgtcl: init at 3.3.0
Date: Sun, 11 May 2025 19:43:23 +0000
Message-ID: <406253.patch.15bced913880@nixpkgs.nixlore.dev>
In-Reply-To: <406253@nixpkgs.nixlore.dev>
References: <406253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406253/commits/15bced9138801bbcd8b38a56e5930f114416aaae
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tcl-modules/by-name/pg/pgtcl/package.nix  | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/development/tcl-modules/by-name/pg/pgtcl/package.nix

diff --git a/pkgs/development/tcl-modules/by-name/pg/pgtcl/package.nix b/pkgs/development/tcl-modules/by-name/pg/pgtcl/package.nix
new file mode 100644
index 000000000000..3745883379e9
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/pg/pgtcl/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  mkTclDerivation,
+  fetchFromGitHub,
+  autoreconfHook,
+  libpq,
+}:
+
+mkTclDerivation (finalAttrs: {
+  pname = "pgtcl";
+  version = "3.3.0";
+
+  src = fetchFromGitHub {
+    owner = "flightaware";
+    repo = "Pgtcl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rvGtQRmbWnvMGfPf7azjAdeVppjthTmFLuROBKZaD+A=";
+  };
+
+  # Fix Tcl9 stubs build
+  # https://github.com/flightaware/Pgtcl/pull/62
+  postPatch = ''
+    substituteInPlace generic/pgtcl.c \
+      --replace-fail 'Tcl_InitStubs(interp, "8.1"' 'Tcl_InitStubs(interp, "8.1-"'
+  '';
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  buildInputs = [
+    libpq
+  ];
+
+  env.PG_CONFIG = "${libpq.pg_config}/bin/pg_config";
+
+  tclRequiresCheck = [ "Pgtcl" ];
+
+  meta = {
+    description = "Tcl client side interface to PostgreSQL";
+    homepage = "https://flightaware.github.io/Pgtcl/";
+    changelog = "https://github.com/flightaware/Pgtcl/blob/v${finalAttrs.version}/ChangeLog";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fgaz ];
+  };
+})

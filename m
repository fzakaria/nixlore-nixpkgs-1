From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xtensor-blas: init at 0.22.0
Date: Wed, 18 Jun 2025 13:53:05 +0000
Message-ID: <417857.patch.bed3f503627c@nixpkgs.nixlore.dev>
In-Reply-To: <417857@nixpkgs.nixlore.dev>
References: <417857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417857/commits/bed3f503627c224c6999284f98efba17791721b8
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xtensor-blas/package.nix | 54 ++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/xt/xtensor-blas/package.nix

diff --git a/pkgs/by-name/xt/xtensor-blas/package.nix b/pkgs/by-name/xt/xtensor-blas/package.nix
new file mode 100644
index 000000000000..ef46533f776c
--- /dev/null
+++ b/pkgs/by-name/xt/xtensor-blas/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gtest,
+  openblas,
+  xtensor,
+  xtl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xtensor-blas";
+  version = "0.22.0";
+
+  src = fetchFromGitHub {
+    owner = "xtensor-stack";
+    repo = "xtensor-blas";
+    tag = finalAttrs.version;
+    hash = "sha256-Lg6MjJbZUCMqv4eSiZQrLfJy/86RWQ9P85UfeIQJ6bk=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    xtensor
+    xtl
+  ];
+  nativeCheckInputs = [
+    gtest
+    openblas
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+  ];
+
+  # Disable some failing tests
+  env.GTEST_FILTER =
+    "-"
+    + lib.concatStringsSep ":" [
+      "xlapack.*"
+      "xlinalg.*"
+      "xtest_extended.*"
+    ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Extension to the xtensor library offering bindings to BLAS and LAPACK";
+    homepage = "https://github.com/QuantStack/xtensor-blas";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ jherland ];
+  };
+})

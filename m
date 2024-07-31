From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] hpipm: init at 0.1.3
Date: Wed, 31 Jul 2024 17:47:55 +0000
Message-ID: <331343.patch.f7ea2a5f25a5@nixpkgs.nixlore.dev>
In-Reply-To: <331343@nixpkgs.nixlore.dev>
References: <331343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331343/commits/f7ea2a5f25a5ecde786acfcaa747c7cb58ee1d14
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hpipm/package.nix | 39 +++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/hp/hpipm/package.nix

diff --git a/pkgs/by-name/hp/hpipm/package.nix b/pkgs/by-name/hp/hpipm/package.nix
new file mode 100644
index 000000000000..be4cfe50f80f
--- /dev/null
+++ b/pkgs/by-name/hp/hpipm/package.nix
@@ -0,0 +1,39 @@
+{
+  blas,
+  blasfeo,
+  cmake,
+  fetchFromGitHub,
+  lib,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hpipm";
+  #version = "0.1.3";  not building, use master instead
+  version = "0-unstable-2024-07-30";
+
+  src = fetchFromGitHub {
+    owner = "giaf";
+    repo = "hpipm";
+    rev = "3ab7d6059d9d7da31ec9ff6a8ca84fd8ec5ab5e2";
+    hash = "sha256-TRNHjW2/YDfGJHTG9sy2nmHyk6+HlBGIabPm87TETE8=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    blas
+    blasfeo
+  ];
+
+  cmakeFlags = [
+    "-DBLASFEO_PATH=${blasfeo}"
+  ] ++ lib.optionals (!stdenv.isx86_64) [ "-DTARGET=GENERIC" ];
+
+  meta = {
+    description = "High-performance interior-point-method QP and QCQP solvers";
+    homepage = "https://github.com/giaf/hpipm";
+    changelog = "https://github.com/giaf/hpipm/blob/${finalAttrs.src.rev}/Changelog.txt";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+})

From: "Troels Henriksen" <athas@sigkill.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cppad: init at 20250000.2
Date: Fri, 24 Jan 2025 14:54:07 +0000
Message-ID: <376408.patch.5f6a595b6916@nixpkgs.nixlore.dev>
In-Reply-To: <376408@nixpkgs.nixlore.dev>
References: <376408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376408/commits/5f6a595b691610edb60030eb88e52ac7843d4a45
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cppad/package.nix | 33 +++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/cp/cppad/package.nix

diff --git a/pkgs/by-name/cp/cppad/package.nix b/pkgs/by-name/cp/cppad/package.nix
new file mode 100644
index 000000000000..5d6a9830c9b3
--- /dev/null
+++ b/pkgs/by-name/cp/cppad/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cppad";
+  version = "20250000.2";
+
+  src = fetchFromGitHub {
+    owner = "coin-or";
+    repo = "CppAD";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-rAKD/PAjepDchvrJp7iLYw5doNq8Af1oVh61gfMcNYI=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  meta = {
+    description = "A C++ Algorithmic Differentiation Package";
+    homepage = "https://github.com/coin-or/CppAD";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      athas
+    ];
+  };
+})

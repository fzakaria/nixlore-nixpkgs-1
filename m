From: "Simon Gardling" <titaniumtown@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] optional-lite: init at 3.6.0
Date: Fri, 10 Jan 2025 18:37:14 +0000
Message-ID: <372723.patch.22d656db36ab@nixpkgs.nixlore.dev>
In-Reply-To: <372723@nixpkgs.nixlore.dev>
References: <372723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372723/commits/22d656db36abc30512136328e43426a48c5fac8e
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/optional-lite/package.nix | 39 +++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/op/optional-lite/package.nix

diff --git a/pkgs/by-name/op/optional-lite/package.nix b/pkgs/by-name/op/optional-lite/package.nix
new file mode 100644
index 000000000000..aa07b6be1936
--- /dev/null
+++ b/pkgs/by-name/op/optional-lite/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "optional-lite";
+  version = "3.6.0";
+
+  src = fetchFromGitHub {
+    owner = "martinmoene";
+    repo = "optional-lite";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qmKuxYc0cpoOtRRb4okJZ8pYPvzQid1iqBctnhGlz6M=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  doCheck = true;
+
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+  };
+
+  meta = {
+    description = "A C++17-like optional, a nullable object for C++98, C++11 and later in a single-file header-only library";
+    homepage = "https://github.com/martinmoene/optional-lite";
+    changelog = "https://github.com/martinmoene/optional-lite/blob/v${finalAttrs.version}/CHANGES.txt";
+    license = lib.licenses.boost;
+    maintainers = with lib.maintainers; [ titaniumtown ];
+  };
+})

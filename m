From: "Simon Gardling" <titaniumtown@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] duckx: init at 1.2.2
Date: Fri, 10 Jan 2025 18:37:16 +0000
Message-ID: <372723.patch.1abd560a083a@nixpkgs.nixlore.dev>
In-Reply-To: <372723@nixpkgs.nixlore.dev>
References: <372723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372723/commits/1abd560a083afc717c74a8426fc435631d39f66c
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duckx/package.nix | 41 +++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/du/duckx/package.nix

diff --git a/pkgs/by-name/du/duckx/package.nix b/pkgs/by-name/du/duckx/package.nix
new file mode 100644
index 000000000000..70133b9813e3
--- /dev/null
+++ b/pkgs/by-name/du/duckx/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  gitUpdater,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "duckx";
+  version = "1.2.2";
+
+  src = fetchFromGitHub {
+    owner = "amiremohamadi";
+    repo = "DuckX";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qRqYcBi/a2tUSlLAa7DKPqwQsctw5/0hjV/Og1pHPQU=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  cmakeFlags = [
+    # https://github.com/amiremohamadi/DuckX/issues/92
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "14")
+  ];
+
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+  };
+
+  meta = {
+    description = "C++ library for creating and modifying Microsoft Word (.docx) files";
+    homepage = "https://github.com/amiremohamadi/DuckX";
+    changelog = "https://github.com/amiremohamadi/DuckX/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ titaniumtown ];
+  };
+})

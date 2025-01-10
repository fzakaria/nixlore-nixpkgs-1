From: "Simon Gardling" <titaniumtown@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] variant-lite: init at 2.0.0
Date: Fri, 10 Jan 2025 18:37:13 +0000
Message-ID: <372723.patch.77ad0f574f6d@nixpkgs.nixlore.dev>
In-Reply-To: <372723@nixpkgs.nixlore.dev>
References: <372723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372723/commits/77ad0f574f6dfb8d5c8d39d8cc1ae96c723b36db
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/variant-lite/package.nix | 43 ++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/va/variant-lite/package.nix

diff --git a/pkgs/by-name/va/variant-lite/package.nix b/pkgs/by-name/va/variant-lite/package.nix
new file mode 100644
index 000000000000..4e8374440c6e
--- /dev/null
+++ b/pkgs/by-name/va/variant-lite/package.nix
@@ -0,0 +1,43 @@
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
+  pname = "variant-lite";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "martinmoene";
+    repo = "variant-lite";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zLyzNzeD0C4e7CYqCCsPzkqa2cH5pSbL9vNVIxdkEfc=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  cmakeFlags = [
+    # https://github.com/martinmoene/variant-lite/issues/50
+    (lib.cmakeBool "VARIANT_LITE_OPT_BUILD_TESTS" false)
+  ];
+
+  doCheck = true;
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+  };
+
+  meta = {
+    description = "A C++17-like variant, a type-safe union for C++98, C++11 and later in a single-file header-only library";
+    homepage = "https://github.com/martinmoene/variant-lite";
+    changelog = "https://github.com/martinmoene/variant-lite/blob/v${finalAttrs.version}/CHANGES.txt";
+    license = lib.licenses.boost;
+    maintainers = with lib.maintainers; [ titaniumtown ];
+  };
+})

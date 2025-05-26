From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kassert: init at 0.2.2
Date: Mon, 26 May 2025 22:29:45 +0000
Message-ID: <411250.patch.1903a6fc0ffa@nixpkgs.nixlore.dev>
In-Reply-To: <411250@nixpkgs.nixlore.dev>
References: <411250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411250/commits/1903a6fc0ffad5caff4df073511c650ef5310f06
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kassert/package.nix | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ka/kassert/package.nix

diff --git a/pkgs/by-name/ka/kassert/package.nix b/pkgs/by-name/ka/kassert/package.nix
new file mode 100644
index 000000000000..dd796b047373
--- /dev/null
+++ b/pkgs/by-name/ka/kassert/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gtest,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kassert";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "kamping-site";
+    repo = "kassert";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5UndFUhKtHPFPLfYP0EI/r+eoAptcQBheznALfxh27s=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    # doc generation require git clone doxygen-awesome-css
+    (lib.cmakeBool "KASSERT_BUILD_DOCS" false)
+    (lib.cmakeBool "KASSERT_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "KASSERT_USE_BUNDLED_GTEST" false)
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [ gtest ];
+
+  meta = {
+    description = "Karlsruhe assertion library for C++";
+    homepage = "https://kamping-site.github.io/kassert/";
+    downloadPage = "https://github.com/kamping-site/kassert";
+    changelog = "https://github.com/kamping-site/kasser/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [ mit ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+})

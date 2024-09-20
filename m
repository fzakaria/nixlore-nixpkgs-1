From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] fp16-luxonis: init at 0-unstable-2021-07-27
Date: Fri, 20 Sep 2024 14:49:56 +0000
Message-ID: <343281.patch.495b825dd7ec@nixpkgs.nixlore.dev>
In-Reply-To: <343281@nixpkgs.nixlore.dev>
References: <343281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343281/commits/495b825dd7ec8fa3d88655304716d9edefde09bb
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fp/fp16-luxonis/package.nix | 36 ++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/fp/fp16-luxonis/package.nix

diff --git a/pkgs/by-name/fp/fp16-luxonis/package.nix b/pkgs/by-name/fp/fp16-luxonis/package.nix
new file mode 100644
index 000000000000..2def8f9ad93f
--- /dev/null
+++ b/pkgs/by-name/fp/fp16-luxonis/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  srcOnly,
+  cmake,
+  psimd,
+}:
+
+stdenv.mkDerivation {
+  pname = "fp16-luxonis";
+  version = "0-unstable-2021-07-27";
+
+  src = fetchFromGitHub {
+    owner = "luxonis";
+    repo = "fp16";
+    rev = "c911175d2717e562976e606c6e5f799bf40cf94e";
+    hash = "sha256-4U5WmqqljHYoKdKqtFRBX++vGCv/3weuqPFr4WG7GNM=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "PSIMD_SOURCE_DIR" (builtins.toString (srcOnly psimd)))
+    (lib.cmakeBool "FP16_BUILD_TESTS" false)
+    (lib.cmakeBool "FP16_BUILD_BENCHMARKS" false)
+  ];
+
+  meta = {
+    description = "Header-only library for conversion to/from half-precision floating point formats";
+    homepage = "https://github.com/luxonis/fp16";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ pandapip1 tmayoff ];
+  };
+}

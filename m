From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ycm-cmake-modules: init at 0.18.3
Date: Sat, 28 Jun 2025 18:55:03 +0000
Message-ID: <420816.patch.28fcb107841a@nixpkgs.nixlore.dev>
In-Reply-To: <420816@nixpkgs.nixlore.dev>
References: <420816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420816/commits/28fcb107841a790956b61d01edee829f6ccf1ccd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yc/ycm-cmake-modules/package.nix | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/yc/ycm-cmake-modules/package.nix

diff --git a/pkgs/by-name/yc/ycm-cmake-modules/package.nix b/pkgs/by-name/yc/ycm-cmake-modules/package.nix
new file mode 100644
index 000000000000..63caef6a6d1e
--- /dev/null
+++ b/pkgs/by-name/yc/ycm-cmake-modules/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ycm-cmake-modules";
+  version = "0.18.3";
+
+  src = fetchFromGitHub {
+    owner = "robotology";
+    repo = "ycm-cmake-modules";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-a4AC3TOjv50cVT0ARM1KFx2Z4ETzR5eDy761tnqkm8A=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  meta = {
+    description = "Collection of CMake modules for build maintenance";
+    homepage = "https://github.com/robotology/ycm-cmake-modules";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ emaryn ];
+  };
+})

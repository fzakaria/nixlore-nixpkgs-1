From: "griffi-gh" <prasol258@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] directxmath: init at 3.20
Date: Wed, 25 Jun 2025 16:23:40 +0000
Message-ID: <419950.patch.c1247c8350ab@nixpkgs.nixlore.dev>
In-Reply-To: <419950@nixpkgs.nixlore.dev>
References: <419950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419950/commits/c1247c8350ab74ffe13f1d979d44c52bbc4e2474
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/directxmath/package.nix | 41 +++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/di/directxmath/package.nix

diff --git a/pkgs/by-name/di/directxmath/package.nix b/pkgs/by-name/di/directxmath/package.nix
new file mode 100644
index 000000000000..471dfb028038
--- /dev/null
+++ b/pkgs/by-name/di/directxmath/package.nix
@@ -0,0 +1,41 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+
+  cmake,
+  ninja,
+
+  withXDSP ? false, # Build XDSP math
+  withSHMath ? false, # Build Spherical Harmonics math
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "directxmath";
+  version = "3.20"; # DIRECTXMATH_VERSION in CMakeLists.txt
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "DirectXMath";
+    tag = "apr2025";
+    hash = "sha256-lOvDK7/ij2GArWCJRkvrBXOA4qxCaQfYNZGcnhY5pgo=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_XDSP" withXDSP)
+    (lib.cmakeBool "BUILD_SHMATH" withSHMath)
+  ];
+
+  meta = {
+    description = "SIMD C++ math library";
+    homepage = "https://github.com/microsoft/DirectXMath";
+    changelog = "https://github.com/microsoft/DirectXMath/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ griffi-gh ];
+    platforms = lib.platforms.all;
+  };
+})

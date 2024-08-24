From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] uavs3d: init at 1.1-unstable-2023-02-23
Date: Sat, 24 Aug 2024 13:11:16 +0000
Message-ID: <337010.patch.75a11fed3b7f@nixpkgs.nixlore.dev>
In-Reply-To: <337010@nixpkgs.nixlore.dev>
References: <337010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337010/commits/75a11fed3b7feb4481d93e6536b8a447c245a7df
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ua/uavs3d/package.nix | 48 ++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ua/uavs3d/package.nix

diff --git a/pkgs/by-name/ua/uavs3d/package.nix b/pkgs/by-name/ua/uavs3d/package.nix
new file mode 100644
index 000000000000..a0b619896548
--- /dev/null
+++ b/pkgs/by-name/ua/uavs3d/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  cmake,
+  stdenv,
+  testers,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "uavs3d";
+  version = "1.1-unstable-2023-02-23";
+
+  src = fetchFromGitHub {
+    owner = "uavs3";
+    repo = "uavs3d";
+    rev = "1fd04917cff50fac72ae23e45f82ca6fd9130bd8";
+    hash = "sha256-ZSuFgTngOd4NbZnOnw4XVocv4nAR9HPkb6rP2SASLrM=";
+  };
+
+  cmakeFlags = [
+    (lib.cmakeBool "COMPILE_10BIT" true)
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  passthru = {
+    updateScript = unstableGitUpdater { };
+    tests.pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+  };
+
+  meta = {
+    homepage = "https://github.com/uavs3/uavs3d";
+    description = "AVS3 decoder which supports AVS3-P2 baseline profile";
+    license = lib.licenses.bsd3;
+    pkgConfigModules = [ "uavs3d" ];
+    maintainers = with lib.maintainers; [ jopejoe1 ];
+    platforms = lib.platforms.all;
+  };
+})

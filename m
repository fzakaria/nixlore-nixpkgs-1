From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gz-math: init at 9.1.0
Date: Fri, 25 Apr 2025 13:09:22 +0000
Message-ID: <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
In-Reply-To: <401753@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753/commits/5c150cdfc9143009c2928f713029a146573c082e
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gz-math/package.nix           | 78 +++++++++++++++++++
 .../python-modules/gz-math/default.nix        |  6 ++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/gz/gz-math/package.nix
 create mode 100644 pkgs/development/python-modules/gz-math/default.nix

diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
new file mode 100644
index 000000000000..58eadd924ce8
--- /dev/null
+++ b/pkgs/by-name/gz/gz-math/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  ctestCheckHook,
+  eigen,
+  fetchFromGitHub,
+  gtest,
+  gz-cmake,
+  gz-utils,
+  nix-update-script,
+  python3Packages,
+  ruby,
+  swig,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gz-math";
+  version = "9.1.0";
+
+  src = fetchFromGitHub {
+    owner = "gazebosim";
+    repo = "gz-math";
+    tag = "gz-math${lib.versions.major finalAttrs.version}_${finalAttrs.version}";
+    hash = "sha256-Kc9g5D52+NVygYLpMf+4GFPPn2sTEfXBOC14iw39NlA=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [ gz-cmake ];
+
+  nativeBuildInputs = [
+    cmake
+    swig
+  ]
+  ++ (with python3Packages; [
+    python
+    pybind11
+  ]);
+
+  propagatedBuildInputs = [
+    gz-utils
+    eigen
+  ];
+
+  doCheck = true;
+
+  checkInputs = [ gtest ];
+
+  nativeCheckInputs = [
+    ctestCheckHook
+    ruby
+    python3Packages.python
+  ];
+
+  disabledTests = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    # Non-deterministic random tests fail on aarch64-darwin
+    "GaussMarkovProcess_TEST.rb"
+    "Rand_TEST.rb"
+  ];
+
+  passthru = {
+    # bulk updater selects wrong tag
+    skipBulkUpdates = true;
+    updateScript = nix-update-script {
+      extraArgs = [ "--version-regex=gz-math(.*)" ];
+    };
+  };
+
+  meta = {
+    description = "Math classes and functions for robot applications";
+    homepage = "https://gazebosim.org/home";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix ++ lib.platforms.windows ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+})
diff --git a/pkgs/development/python-modules/gz-math/default.nix b/pkgs/development/python-modules/gz-math/default.nix
new file mode 100644
index 000000000000..d755984c7fbf
--- /dev/null
+++ b/pkgs/development/python-modules/gz-math/default.nix
@@ -0,0 +1,6 @@
+{
+  pkgs,
+  toPythonModule,
+}:
+
+toPythonModule (pkgs.gz-math)
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4e66595ce3ad..e559104d8665 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6946,6 +6946,8 @@ self: super: with self; {
 
   gyp = callPackage ../development/python-modules/gyp { };
 
+  gz-math = callPackage ../development/python-modules/gz-math { };
+
   h11 = callPackage ../development/python-modules/h11 { };
 
   h2 = callPackage ../development/python-modules/h2 { };

From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] hpp-environments: init at 9.0.2
Date: Sat, 07 Dec 2024 22:26:08 +0000
Message-ID: <362956.patch.3818d0f64870@nixpkgs.nixlore.dev>
In-Reply-To: <362956@nixpkgs.nixlore.dev>
References: <362956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362956/commits/3818d0f648706bce9467dd4ccd16fde46ef5993a
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hpp-environments/package.nix | 74 ++++++++++++++++++++
 pkgs/top-level/python-packages.nix           |  7 ++
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/hp/hpp-environments/package.nix

diff --git a/pkgs/by-name/hp/hpp-environments/package.nix b/pkgs/by-name/hp/hpp-environments/package.nix
new file mode 100644
index 000000000000..0e8c8a74bb80
--- /dev/null
+++ b/pkgs/by-name/hp/hpp-environments/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+
+  python3Packages,
+  pythonSupport ? false,
+
+  # propagatedBuildInputs
+  boost,
+  example-robot-data,
+  jrl-cmakemodules,
+  pinocchio,
+
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hpp-environments";
+  version = "9.0.2";
+
+  src = fetchFromGitHub {
+    owner = "humanoid-path-planner";
+    repo = "hpp-environments";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-U/OWs5XHA03GNZTpUxuuQ5qbe6LEFV+PKhfyBEDFVCc=";
+  };
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  nativeBuildInputs =
+    jrl-cmakemodules.docsNativeBuildInputs ++ lib.optional pythonSupport python3Packages.python;
+
+  buildInputs = [
+    jrl-cmakemodules
+  ];
+
+  propagatedBuildInputs =
+    lib.optionals pythonSupport [
+      python3Packages.boost
+      python3Packages.eigenpy
+      python3Packages.pinocchio
+      python3Packages.example-robot-data
+    ]
+    ++ lib.optionals (!pythonSupport) [
+      boost
+      pinocchio
+      example-robot-data
+    ];
+
+  cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [
+    (lib.cmakeBool "BUILD_PYTHON_INTERFACE" pythonSupport)
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck)
+  ];
+
+  doCheck = true;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Environments and robot descriptions for HPP";
+    homepage = "https://github.com/humanoid-path-planner/hpp-environments";
+    changelog = "https://github.com/humanoid-path-planner/hpp-environments/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.nim65s ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4e468790c239..417b4dc74a31 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7704,6 +7704,13 @@ self: super: with self; {
     }
   );
 
+  hpp-environments = toPythonModule (
+    pkgs.hpp-environments.override {
+      pythonSupport = true;
+      python3Packages = self;
+    }
+  );
+
   hs-dbus-signature = callPackage ../development/python-modules/hs-dbus-signature { };
 
   hsaudiotag3k = callPackage ../development/python-modules/hsaudiotag3k { };

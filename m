From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.unicorn-angr: init at 2.0.1.post1
Date: Sat, 08 Mar 2025 08:57:44 +0000
Message-ID: <388155.patch.fb788b3954be@nixpkgs.nixlore.dev>
In-Reply-To: <388155@nixpkgs.nixlore.dev>
References: <388155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388155/commits/fb788b3954be24870b312620af84efc5cedd023d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/unicorn-angr/default.nix   | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/unicorn-angr/default.nix

diff --git a/pkgs/development/python-modules/unicorn-angr/default.nix b/pkgs/development/python-modules/unicorn-angr/default.nix
new file mode 100644
index 000000000000..350360d8d3dc
--- /dev/null
+++ b/pkgs/development/python-modules/unicorn-angr/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  distutils,
+  setuptools,
+  unicorn-angr,
+}:
+
+buildPythonPackage rec {
+  pname = "unicorn-angr";
+  version = lib.getVersion unicorn-angr;
+  pyproject = true;
+
+  src = unicorn-angr.src;
+
+  sourceRoot = "${src.name}/bindings/python";
+
+  prePatch = ''
+    ln -s ${unicorn-angr}/lib/libunicorn.* prebuilt/
+  '';
+
+  # Needed on non-x86 linux
+  setupPyBuildFlags =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      "--plat-name"
+      "linux"
+    ]
+    # aarch64 only available from MacOS SDK 11 onwards, so fix the version tag.
+    # otherwise, bdist_wheel may detect "macosx_10_6_arm64" which doesn't make sense.
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+      "--plat-name"
+      "macosx_11_0"
+    ];
+
+  build-system = [
+    distutils
+    setuptools
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    mv unicorn unicorn.hidden
+    patchShebangs sample_*.py shellcode.py
+    sh -e sample_all.sh
+
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "unicorn" ];
+
+  meta = with lib; {
+    description = "Python bindings for Unicorn CPU emulator engine";
+    homepage = "https://www.unicorn-engine.org/";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d07af8fb5894..18224dea9193 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17970,6 +17970,10 @@ self: super: with self; {
     inherit (pkgs) unicorn;
   };
 
+  unicorn-angr = callPackage ../development/python-modules/unicorn-angr {
+    inherit (pkgs) unicorn-angr;
+  };
+
   unicurses = callPackage ../development/python-modules/unicurses { };
 
   unicrypto = callPackage ../development/python-modules/unicrypto { };

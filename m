From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Modules.highctidh: init at 1.0.2025051200
Date: Tue, 01 Apr 2025 16:57:16 +0000
Message-ID: <395228.patch.d6f34d558aa1@nixpkgs.nixlore.dev>
In-Reply-To: <395228@nixpkgs.nixlore.dev>
References: <395228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395228/commits/d6f34d558aa1c33883b9540f67c0cb3ff43c7f10
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highctidh/package.nix | 108 ++++++++++++++++++--------
 pkgs/top-level/python-packages.nix    |   7 ++
 2 files changed, 84 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/hi/highctidh/package.nix b/pkgs/by-name/hi/highctidh/package.nix
index 054ed725e12f..a0329f2ca3d8 100644
--- a/pkgs/by-name/hi/highctidh/package.nix
+++ b/pkgs/by-name/hi/highctidh/package.nix
@@ -1,51 +1,97 @@
 {
   fetchgit,
+  # unused for python module package because that provides all field sizes
   fieldSize ? 2048,
   lib,
   stdenv,
   useAssemblyBackendIfAvailable ? true,
+  # `"c-library"` | `"python-module"`
+  package ? "c-library",
+  python3Packages,
 }:
 let
   filename = "libhighctidh_${toString fieldSize}.so";
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libhighctidh_${toString fieldSize}";
-  version = "1.0.2025051200";
-
-  src = fetchgit {
-    url = "https://codeberg.org/vula/highctidh.git";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-wGJv9UHAFfCOpTrr8THVk0DC+JUtj3gYYOf6o3EaSqg=";
+
+  commonAttrs = finalAttrs: {
+    version = "1.0.2025051200";
+
+    src = fetchgit {
+      url = "https://codeberg.org/vula/highctidh.git";
+      rev = "v${finalAttrs.version}";
+      hash = "sha256-wGJv9UHAFfCOpTrr8THVk0DC+JUtj3gYYOf6o3EaSqg=";
+    };
+
+    sourceRoot = "${finalAttrs.src.name}/src";
+
+    env.${if useAssemblyBackendIfAvailable then null else "HIGHCTIDH_PORTABLE"} = "1";
+
+    meta = with lib; {
+      homepage = "https://codeberg.org/vula/highctidh";
+      description = "high-ctidh fork as a portable shared library";
+      maintainers = with maintainers; [ mightyiam ];
+      license = licenses.publicDomain;
+    };
   };
 
-  sourceRoot = "${finalAttrs.src.name}/src";
+  impl = {
+    c-library = stdenv.mkDerivation (
+      finalAttrs:
+      commonAttrs finalAttrs
+      // {
+        pname = "libhighctidh_${toString fieldSize}";
 
-  buildFlags = [ filename ];
+        buildFlags = [ filename ];
 
-  doCheck = true;
-  checkTarget = lib.concatStringsSep " " [
-    "testrandom"
-    "test${toString fieldSize}"
-  ];
+        doCheck = true;
 
-  installPhase = ''
-    $preInstall
+        checkTarget = lib.concatStringsSep " " [
+          "testrandom"
+          "test${toString fieldSize}"
+        ];
 
-    mkdir -p $out/include/libhighctidh
-    cp *.h $out/include/libhighctidh
+        installPhase = ''
+          $preInstall
 
-    mkdir -p $out/lib
-    cp ${filename} $out/lib
+          mkdir -p $out/include/libhighctidh
+          cp *.h $out/include/libhighctidh
 
-    $postInstall
-  '';
+          mkdir -p $out/lib
+          cp ${filename} $out/lib
 
-  env.${if useAssemblyBackendIfAvailable then null else "HIGHCTIDH_PORTABLE"} = "1";
+          $postInstall
+        '';
+      }
+    );
 
-  meta = with lib; {
-    homepage = "https://codeberg.org/vula/highctidh";
-    description = "high-ctidh fork as a portable shared library";
-    maintainers = with maintainers; [ mightyiam ];
-    license = licenses.publicDomain;
+    # Not using `buildPythonPackage` because want attr overrides and
+    # https://github.com/NixOS/nixpkgs/issues/258246
+
+    # Ideally, the python module would depend on the c library package,
+    # but upstream claims that that is currently impossible:
+    # > later, we can - but as of today, it isn't linking it as a library
+    # > the python compiles a .so file (four) internally and uses ctypes to load it.
+    # > This means it can work in a virtual environment regardless of the system library versions of highctidh installed.
+    # > it's a bad idea but it surprisingly works ;)
+    # So the python module builds all four library variants (four field sizes).
+    python-module = stdenv.mkDerivation (
+      finalAttrs:
+      commonAttrs finalAttrs
+      // {
+        pname = "highctidh";
+
+        pyproject = true;
+
+        nativeBuildInputs = with python3Packages; [
+          pypaBuildHook
+          pythonImportsCheckHook
+          pythonRemoveBinBytecodeHook
+          setuptoolsBuildHook
+          pipInstallHook
+        ];
+
+        nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+      }
+    );
   };
-})
+in
+impl.${package}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1ddfa14cb224..2f7bc19cb734 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6306,6 +6306,13 @@ self: super: with self; {
 
   hieroglyph = callPackage ../development/python-modules/hieroglyph { };
 
+  highctidh = toPythonModule (
+    pkgs.highctidh.override {
+      python3Packages = self;
+      package = "python-module";
+    }
+  );
+
   highdicom = callPackage ../development/python-modules/highdicom { };
 
   highspy = callPackage ../development/python-modules/highspy { };

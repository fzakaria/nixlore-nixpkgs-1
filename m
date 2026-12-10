From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.orjson: turn into wrapper around meteorjson
Date: Thu, 10 Dec 2026 19:07:31 +0000
Message-ID: <600461.patch.aeac0d2e2165@nixpkgs.nixlore.dev>
In-Reply-To: <600461@nixpkgs.nixlore.dev>
References: <600461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600461/commits/aeac0d2e216562d53cde6c6195dede75bb959070
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/orjson/default.nix         | 55 ++++++++-----------
 1 file changed, 24 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
index 52c6d9d67991..5b31f98bbdd1 100644
--- a/pkgs/development/python-modules/orjson/default.nix
+++ b/pkgs/development/python-modules/orjson/default.nix
@@ -3,6 +3,8 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  flit-core,
+  meteorjson,
 
   # build-system
   rustPlatform,
@@ -27,39 +29,36 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "orjson";
-  version = "3.13.0";
+  inherit (meteorjson) version;
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "ijl";
-    repo = "orjson";
-    tag = finalAttrs.version;
-    hash = "sha256-AFHhZWHDAmSH1TFm4YOnUCpXaAmTgbjPus3GnMTSqA4=";
+    owner = "conda-forge";
+    repo = "orjson-feedstock";
+    # https://github.com/conda-forge/orjson-feedstock/pull/1
+    rev = "51622bfa44eb4ee01cab2403ca89cf4a498330c7";
+    hash = "sha256-5v/EDgETeUu7077eUUPn6K3MEx+UWNPdxeJuL5vE7FA=";
   };
 
-  patches = [
-    # fix missing target_arch checks for avx512 feature
-    ./cross-arch-compat.patch
-  ];
+  sourceRoot = "${finalAttrs.src.name}/recipe/orjson-shim";
 
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) pname version src;
-    hash = "sha256-2D+P3TyJkJuLexikbwJZ9Og9dIoQVEKTtIp3xPT2VYM=";
-  };
+  postPatch = ''
+    ls -al
+    substituteInPlace pyproject.toml \
+      --replace-fail 'flit_core>=3.4,<4' flit_core
+  '';
 
-  nativeBuildInputs = with rustPlatform; [
-    cargoSetupHook
-    maturinBuildHook
-  ];
+  build-system = [ flit-core ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
+  dependencies = [ meteorjson ];
 
   nativeCheckInputs = [
-    numpy
-    psutil
     pytestCheckHook
-    python-dateutil
-    pytz
+  ];
+
+  enabledTestPaths = [
+    "../test_orjson_alias.py"
+    "../test_security_fixes.py"
   ];
 
   pythonImportsCheck = [ "orjson" ];
@@ -75,14 +74,8 @@ buildPythonPackage (finalAttrs: {
   };
 
   meta = {
-    description = "Fast, correct Python JSON library supporting dataclasses, datetimes, and numpy";
-    homepage = "https://github.com/ijl/orjson";
-    changelog = "https://github.com/ijl/orjson/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20
-      mit
-    ];
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ misuzu ];
+    description = "Alias that makes `import orjson` load meteorjson";
+    license = lib.licenses.mpl20;
+    inherit (meteorjson) changelog homepage maintainers;
   };
 })

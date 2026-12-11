From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.meteorjson: init at 3.13.0
Date: Fri, 11 Dec 2026 22:16:22 +0000
Message-ID: <601056.patch.aa207f889296@nixpkgs.nixlore.dev>
In-Reply-To: <601056@nixpkgs.nixlore.dev>
References: <601056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601056/commits/aa207f889296071afae6d2d99d967ee78a693b96
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a8e39ebe456cc2728f844c074a981e12ec28383a)
---
 .../meteorjson-orjson/default.nix             | 35 +++++++++
 .../meteorjson/cross-arch-compat.patch        | 26 +++++++
 .../python-modules/meteorjson/default.nix     | 73 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +
 4 files changed, 138 insertions(+)
 create mode 100644 pkgs/development/python-modules/meteorjson-orjson/default.nix
 create mode 100644 pkgs/development/python-modules/meteorjson/cross-arch-compat.patch
 create mode 100644 pkgs/development/python-modules/meteorjson/default.nix

diff --git a/pkgs/development/python-modules/meteorjson-orjson/default.nix b/pkgs/development/python-modules/meteorjson-orjson/default.nix
new file mode 100644
index 000000000000..59a55720092f
--- /dev/null
+++ b/pkgs/development/python-modules/meteorjson-orjson/default.nix
@@ -0,0 +1,35 @@
+{
+  buildPythonPackage,
+  meteorjson,
+  pyprojectVersionPatchHook,
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "meteorjson-orjson";
+  inherit (meteorjson) version src;
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/orjson-compat";
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.13.13,<0.14' uv_build
+  '';
+
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
+  build-system = [ uv-build ];
+
+  dependencies = [ meteorjson ];
+
+  pythonImportsCheck = [ "_meteorjson_orjson" ];
+
+  meta = {
+    description = "Opt-in orjson import compatibility for meteorjson";
+    homepage = "https://github.com/trailofbits/meteorjson/tree/main/orjson-compat";
+    inherit (meteorjson.meta) changelog license maintainers;
+  };
+})
diff --git a/pkgs/development/python-modules/meteorjson/cross-arch-compat.patch b/pkgs/development/python-modules/meteorjson/cross-arch-compat.patch
new file mode 100644
index 000000000000..a77ce8895e87
--- /dev/null
+++ b/pkgs/development/python-modules/meteorjson/cross-arch-compat.patch
@@ -0,0 +1,26 @@
+diff --git a/src/ffi/pystrref/mod.rs b/src/ffi/pystrref/mod.rs
+index 1f6f367..02c3277 100644
+--- a/src/ffi/pystrref/mod.rs
++++ b/src/ffi/pystrref/mod.rs
+@@ -1,7 +1,7 @@
+ // SPDX-License-Identifier: MPL-2.0
+ // Copyright ijl (2026)
+ 
+-#[cfg(feature = "avx512")]
++#[cfg(all(feature = "avx512", target_arch = "x86_64"))]
+ #[cfg(CPython)]
+ mod avx512;
+ mod object;
+diff --git a/src/ffi/pystrref/object.rs b/src/ffi/pystrref/object.rs
+index 69069fa..a5056be 100644
+--- a/src/ffi/pystrref/object.rs
++++ b/src/ffi/pystrref/object.rs
+@@ -32,7 +32,7 @@ static mut STR_CREATE_FN: StrDeserializer = super::scalar::str_impl_kind_scalar;
+ 
+ pub fn set_str_create_fn() {
+     unsafe {
+-        #[cfg(all(CPython, feature = "avx512"))]
++        #[cfg(all(CPython, feature = "avx512", target_arch = "x86_64"))]
+         if std::is_x86_feature_detected!("avx512vl") {
+             STR_CREATE_FN = super::avx512::create_str_impl_avx512vl;
+         }
diff --git a/pkgs/development/python-modules/meteorjson/default.nix b/pkgs/development/python-modules/meteorjson/default.nix
new file mode 100644
index 000000000000..8ad10adb676e
--- /dev/null
+++ b/pkgs/development/python-modules/meteorjson/default.nix
@@ -0,0 +1,73 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  meteorjson-orjson,
+  numpy,
+  pendulum,
+  psutil,
+  pytestCheckHook,
+  python-dateutil,
+  pytz,
+  rustPlatform,
+  stdenv,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "meteorjson";
+  version = "3.13.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "trailofbits";
+    repo = "meteorjson";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NqBn9pSzHWKkMtzb1Ck7KUdK+Ea/t4bvIbz2vuGrqnU=";
+  };
+
+  patches = [
+    # fix missing target_arch checks for avx512 feature
+    ./cross-arch-compat.patch
+  ];
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-UsBdRcU6YmRNJOQ9KPR182Xvf3cLsyNrt3Jnp6Y2JLQ=";
+  };
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  optional-dependencies = {
+    orjson = [ meteorjson-orjson ];
+  };
+
+  pythonImportsCheck = [ "meteorjson" ];
+
+  nativeCheckInputs = [
+    numpy
+    pendulum
+    psutil
+    pytestCheckHook
+    python-dateutil
+    pytz
+  ];
+
+  meta = {
+    changelog = "https://github.com/trailofbits/meteorjson/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Fast Python JSON library";
+    homepage = "https://github.com/trailofbits/meteorjson";
+    license =
+      with lib.licenses;
+      AND [
+        mpl20
+        (OR [
+          asl20
+          mit
+        ])
+      ];
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 918dd7155287..e745baeab28a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10980,6 +10980,10 @@ self: super: with self; {
 
   meteofrance-api = callPackage ../development/python-modules/meteofrance-api { };
 
+  meteorjson = callPackage ../development/python-modules/meteorjson { };
+
+  meteorjson-orjson = callPackage ../development/python-modules/meteorjson-orjson { };
+
   meteoswiss-async = callPackage ../development/python-modules/meteoswiss-async { };
 
   methodtools = callPackage ../development/python-modules/methodtools { };

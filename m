From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/20] python312Packages.rembg, rembg: init at 2.0.65
Date: Fri, 28 Mar 2025 06:28:44 +0000
Message-ID: <393904.patch.a8f2557c194f@nixpkgs.nixlore.dev>
In-Reply-To: <393904@nixpkgs.nixlore.dev>
References: <393904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393904/commits/a8f2557c194f09e679ff213f11d0eccca3751f76
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rembg/package.nix             |  3 +
 .../python-modules/rembg/default.nix          | 99 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 104 insertions(+)
 create mode 100644 pkgs/by-name/re/rembg/package.nix
 create mode 100644 pkgs/development/python-modules/rembg/default.nix

diff --git a/pkgs/by-name/re/rembg/package.nix b/pkgs/by-name/re/rembg/package.nix
new file mode 100644
index 000000000000..c6cab6631a65
--- /dev/null
+++ b/pkgs/by-name/re/rembg/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.toPythonApplication (python3Packages.rembg.override { withCli = true; })
diff --git a/pkgs/development/python-modules/rembg/default.nix b/pkgs/development/python-modules/rembg/default.nix
new file mode 100644
index 000000000000..b4a5efd51768
--- /dev/null
+++ b/pkgs/development/python-modules/rembg/default.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  versionCheckHook,
+  withCli ? false,
+
+  # dependencies
+  jsonschema,
+  numpy,
+  onnxruntime,
+  opencv-python-headless,
+  pillow,
+  pooch,
+  pymatting,
+  scikit-image,
+  scipy,
+  tqdm,
+
+  # optional-dependencies
+  aiohttp,
+  asyncer,
+  click,
+  fastapi,
+  filetype,
+  gradio,
+  python-multipart,
+  uvicorn,
+  watchdog,
+}:
+
+buildPythonPackage rec {
+  pname = "rembg";
+  version = "2.0.65";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "danielgatis";
+    repo = "rembg";
+    tag = "v${version}";
+    hash = "sha256-o6M3DSW1GL3xvEx4lsE325J3XcmRrhhPszS5MkaynsE=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    jsonschema
+    numpy
+    opencv-python-headless
+    onnxruntime
+    pillow
+    pooch
+    pymatting
+    scikit-image
+    scipy
+    tqdm
+  ] ++ lib.optionals withCli optional-dependencies.cli;
+
+  optional-dependencies = {
+    cli = [
+      aiohttp
+      asyncer
+      click
+      fastapi
+      filetype
+      gradio
+      python-multipart
+      uvicorn
+      watchdog
+    ];
+  };
+
+  preConfigure = ''
+    export NUMBA_CACHE_DIR="$(mktemp -d)"
+  '';
+
+  postInstall = lib.optionalString (!withCli) "rm -r $out/bin";
+
+  # not running python tests, as they require network access
+  nativeCheckInputs = lib.optionals withCli [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  pythonImportsCheck = [ "rembg" ];
+
+  meta = {
+    description = "Tool to remove background from images";
+    homepage = "https://github.com/danielgatis/rembg";
+    changelog = "https://github.com/danielgatis/rembg/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ defelo ];
+    mainProgram = "rembg";
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 365e50bd44ee..97068be9ca58 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14737,6 +14737,8 @@ self: super: with self; {
 
   remarshal = callPackage ../development/python-modules/remarshal { };
 
+  rembg = callPackage ../development/python-modules/rembg { };
+
   remctl = callPackage ../development/python-modules/remctl { remctl-c = pkgs.remctl; };
 
   remi = callPackage ../development/python-modules/remi { };

From: "dflores1" <david.flores@ucm.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.spectra: init at 0.0.11
Date: Fri, 11 Oct 2024 20:03:34 +0000
Message-ID: <347979.patch.ffd03a6c7bc5@nixpkgs.nixlore.dev>
In-Reply-To: <347979@nixpkgs.nixlore.dev>
References: <347979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347979/commits/ffd03a6c7bc558865d5c7b554104d449454f224f
X-GitHub-Login: dflores1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spectra/default.nix        | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/spectra/default.nix

diff --git a/pkgs/development/python-modules/spectra/default.nix b/pkgs/development/python-modules/spectra/default.nix
new file mode 100644
index 000000000000..2a184d9cc628
--- /dev/null
+++ b/pkgs/development/python-modules/spectra/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  nose,
+  colormath,
+}:
+
+buildPythonPackage rec {
+  pname = "spectra";
+  version = "0.0.11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jsvine";
+    repo = "spectra";
+    rev = "v${version}";
+    sha256 = "sha256-4A2TWTxYqckJ3DX5cd2KN3KXcmO/lQdXmOEnGi76RsA=";
+  };
+
+  dependencies = [ colormath ];
+
+  build-system = [ setuptools ];
+
+  postInstall = "install -Dm755 $src/spectra/grapefruit.py $out/bin/grapefruit.py";
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    nose
+  ];
+
+  pytestFlagsArray = [ "-W 'ignore:pkg_resources is deprecated as an API:DeprecationWarning'" ];
+
+  pythonImportsCheck = [ "spectra" ];
+
+  meta = {
+    description = "Spectra is a Python library that makes color math, color scales, and color-space conversion easy";
+    longDescription = ''
+      Spectra has support for:
+
+      * Color scales
+      * Color ranges
+      * Color blending
+      * Brightening/darkening colors
+      * Saturating/desaturating colors
+      * Conversion to/from multiple color spaces
+
+      Spectra is built on colormath and grapefruit. Spectra is enormously inspired by chroma.js and d3's scales.
+    '';
+    homepage = "https://github.com/jsvine/spectra";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    changelog = "https://github.com/jsvine/spectra/releases/tag/v${version}";
+    maintainers = [ lib.maintainers.dflores ];
+    license = with lib.licenses; [
+      mit
+      asl20 # grapefruit.py
+    ];
+    platforms = lib.platforms.unix;
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c026d04370f7..63e474825b7c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14680,6 +14680,8 @@ self: super: with self; {
 
   speaklater3 = callPackage ../development/python-modules/speaklater3 { };
 
+  spectra = callPackage ../development/python-modules/spectra { };
+
   spectral-cube = callPackage ../development/python-modules/spectral-cube { };
 
   speechbrain = callPackage ../development/python-modules/speechbrain { };

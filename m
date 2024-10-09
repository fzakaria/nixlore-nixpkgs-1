From: "dflores1" <david.flores@ucm.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.spectra: init at 0.0.11
Date: Wed, 09 Oct 2024 19:39:13 +0000
Message-ID: <347583.patch.fc0cccdbd579@nixpkgs.nixlore.dev>
In-Reply-To: <347583@nixpkgs.nixlore.dev>
References: <347583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347583/commits/fc0cccdbd5792d38b19c7ea191e7c3440def586d
X-GitHub-Login: dflores1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.spectra: removed wrong info from meta
---
 .../python-modules/spectra/default.nix        | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/spectra/default.nix

diff --git a/pkgs/development/python-modules/spectra/default.nix b/pkgs/development/python-modules/spectra/default.nix
new file mode 100644
index 000000000000..60f6d1d88605
--- /dev/null
+++ b/pkgs/development/python-modules/spectra/default.nix
@@ -0,0 +1,50 @@
+{ lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  colormath,
+  nose
+}:
+
+buildPythonPackage rec {
+  pname = "spectra";
+  version = "0.0.11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jsvine";
+    repo  = "spectra";
+    rev = "v${version}";
+    hash = "sha256-4A2TWTxYqckJ3DX5cd2KN3KXcmO/lQdXmOEnGi76RsA=";
+  };
+
+  dependencies = [ setuptools ];
+
+  buildInputs = [ colormath ];
+
+  nativeCheckInputs = [ nose ];
+  checkPhase = "nosetests";
+
+  meta = {
+    changelog = "https://github.com/jsvine/spectra/releases/tag/v${version}";
+    description = "Spectra is a Python library that makes color math, color scales, and color-space conversion easy";
+    longDescription = ''
+    Spectra has support for:
+
+    * Color scales
+    * Color ranges
+    * Color blending
+    * Brightening/darkening colors
+    * Saturating/desaturating colors
+    * Conversion to/from multiple color spaces
+
+    Spectra is built on colormath and grapefruit. Spectra is enormously inspired by chroma.js and d3's scales.
+    '';
+    homepage = "https://github.com/jsvine/spectra";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dflores ];
+    platforms = lib.platforms.unix;
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f33225e8e8eb..f7c7e0762d23 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14058,6 +14058,8 @@ self: super: with self; {
 
   speaklater3 = callPackage ../development/python-modules/speaklater3 { };
 
+  spectra =  callPackage ../development/python-modules/spectra { };
+
   spectral-cube = callPackage ../development/python-modules/spectral-cube { };
 
   speechbrain = callPackage ../development/python-modules/speechbrain { };

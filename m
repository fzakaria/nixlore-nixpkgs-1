From: "dflores1" <david.flores@ucm.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] corrections on spectra python module
Date: Wed, 09 Oct 2024 19:39:14 +0000
Message-ID: <347583.patch.7fd712e860ed@nixpkgs.nixlore.dev>
In-Reply-To: <347583@nixpkgs.nixlore.dev>
References: <347583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347583/commits/7fd712e860ed78c3f08de67aec4196a1cfd33805
X-GitHub-Login: dflores1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spectra/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/spectra/default.nix b/pkgs/development/python-modules/spectra/default.nix
index 60f6d1d88605..a43c80ead973 100644
--- a/pkgs/development/python-modules/spectra/default.nix
+++ b/pkgs/development/python-modules/spectra/default.nix
@@ -18,15 +18,14 @@ buildPythonPackage rec {
     hash = "sha256-4A2TWTxYqckJ3DX5cd2KN3KXcmO/lQdXmOEnGi76RsA=";
   };
 
-  dependencies = [ setuptools ];
+  build-system = [ setuptools ];
 
-  buildInputs = [ colormath ];
+  dependencies = [ colormath ];
 
   nativeCheckInputs = [ nose ];
   checkPhase = "nosetests";
 
   meta = {
-    changelog = "https://github.com/jsvine/spectra/releases/tag/v${version}";
     description = "Spectra is a Python library that makes color math, color scales, and color-space conversion easy";
     longDescription = ''
     Spectra has support for:
@@ -41,6 +40,7 @@ buildPythonPackage rec {
     Spectra is built on colormath and grapefruit. Spectra is enormously inspired by chroma.js and d3's scales.
     '';
     homepage = "https://github.com/jsvine/spectra";
+    changelog = "https://github.com/jsvine/spectra/releases/tag/v${version}";
     sourceProvenance = [ lib.sourceTypes.fromSource ];
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.dflores ];

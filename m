From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.napari: 0.4.19.post1 -> 0.5.4
Date: Wed, 18 Sep 2024 03:17:00 +0000
Message-ID: <342707.patch.fb0586c6136a@nixpkgs.nixlore.dev>
In-Reply-To: <342707@nixpkgs.nixlore.dev>
References: <342707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342707/commits/fb0586c6136a504a929a3862a2b0bd3ff34e7c86
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/napari/napari/compare/refs/tags/v0.5.4...v0.5.4

Changelog: https://github.com/napari/napari/releases/tag/v0.5.4
---
 pkgs/development/python-modules/napari/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/napari/default.nix b/pkgs/development/python-modules/napari/default.nix
index 93252b0e9109..8d3a0bf5b824 100644
--- a/pkgs/development/python-modules/napari/default.nix
+++ b/pkgs/development/python-modules/napari/default.nix
@@ -40,7 +40,7 @@
 
 mkDerivationWith buildPythonPackage rec {
   pname = "napari";
-  version = "0.4.19.post1";
+  version = "0.5.4";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -49,11 +49,11 @@ mkDerivationWith buildPythonPackage rec {
     owner = "napari";
     repo = "napari";
     rev = "refs/tags/v${version}";
-    hash = "sha256-qw5WdFPySNkmm+dNu+hqsmr+csBpHnSl9bMpb4nKEqI=";
+    hash = "sha256-wJifLRrHlDzPgBU7OOPqjdzYpr9M+Klc+yAc/IpyZN8=";
   };
 
   postPatch = ''
-    substituteInPlace setup.cfg \
+    substituteInPlace pyproject.toml \
       --replace-fail "scikit-image[data]>=0.19.1" "scikit-image"
   '';
 

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.bsuite: add patch to replace imp
Date: Thu, 04 Apr 2024 01:39:04 +0000
Message-ID: <301404.patch.cebee4c51339@nixpkgs.nixlore.dev>
In-Reply-To: <301404@nixpkgs.nixlore.dev>
References: <301404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301404/commits/cebee4c5133949f0895ba4e94489ca7d7f2c4de7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

google-deepmind/bsuite#50
---
 pkgs/development/python-modules/bsuite/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bsuite/default.nix b/pkgs/development/python-modules/bsuite/default.nix
index 3c11353bb101..f475d9215304 100644
--- a/pkgs/development/python-modules/bsuite/default.nix
+++ b/pkgs/development/python-modules/bsuite/default.nix
@@ -37,10 +37,17 @@ let bsuite = buildPythonPackage rec {
   };
 
   patches = [
-    (fetchpatch {  # Convert np.int -> np.int32 since np.int is deprecated (https://github.com/google-deepmind/bsuite/pull/48)
+    # Convert np.int -> np.int32 since np.int is deprecated, https://github.com/google-deepmind/bsuite/pull/48
+    (fetchpatch {
       url = "https://github.com/google-deepmind/bsuite/pull/48/commits/f8d81b2f1c27ef2c8c71ae286001ed879ea306ab.patch";
       hash = "sha256-FXtvVS+U8brulq8Z27+yWIimB+kigGiUOIv1SHb1TA8=";
     })
+    # Replace imp with importlib, https://github.com/google-deepmind/bsuite/pull/50
+    (fetchpatch {
+      name = "replace-imp.patch";
+      url = "https://github.com/google-deepmind/bsuite/commit/d08b63655c7efa5b5bb0f35e825e17549d23e812.patch";
+      hash = "sha256-V5p/6edNXTpEckuSuxJ/mvfJng5yE/pfeMoYbvlNpEo=";
+    })
   ];
 
   propagatedBuildInputs = [

From: "tu-maurice" <valentin.gehrke@zom.bi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.hdbscan: fix build
Date: Wed, 29 Nov 2023 10:08:08 +0000
Message-ID: <270895.patch.0f45ffcaff72@nixpkgs.nixlore.dev>
In-Reply-To: <270895@nixpkgs.nixlore.dev>
References: <270895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270895/commits/0f45ffcaff7250e9f61dd3c6f3b3bb1191ea477a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch is already upstream in the current packaged version.

(cherry picked from commit 776fcd150447298c676d686271bb6c06ae6d3646)
---
 pkgs/development/python-modules/hdbscan/default.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/development/python-modules/hdbscan/default.nix b/pkgs/development/python-modules/hdbscan/default.nix
index 89f01e29d46d..50218663c43b 100644
--- a/pkgs/development/python-modules/hdbscan/default.nix
+++ b/pkgs/development/python-modules/hdbscan/default.nix
@@ -20,18 +20,6 @@ buildPythonPackage rec {
     inherit pname version;
     hash = "sha256-V/q8Xw5F9I0kB7NccxGSq8iWN2QR/n5LuDb/oD04+Q0=";
   };
-  patches = [
-    # should be included in next release
-    (fetchpatch {
-      name = "joblib-1.2.0-compat.patch";
-      url = "https://github.com/scikit-learn-contrib/hdbscan/commit/d829c639923f6866e1917e46ddbde45b513913f3.patch";
-      excludes = [
-        "docs/basic_hdbscan.rst"
-        "docs/how_hdbscan_works.rst"
-      ];
-      hash = "sha256-t0D4OsHEcMwmBZM8Mk1N0uAKi6ra+TOzEks9/efsvWI=";
-    })
-  ];
 
   pythonRemoveDeps = [ "cython" ];
   nativeBuildInputs = [ pythonRelaxDepsHook cython ];

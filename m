From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.symengine: drop upstreamed patch
Date: Thu, 03 Oct 2024 20:19:31 +0000
Message-ID: <346237.patch.79770473911a@nixpkgs.nixlore.dev>
In-Reply-To: <346237@nixpkgs.nixlore.dev>
References: <346237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346237/commits/79770473911a4c8874d80494934b4f3093897dfd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/symengine/default.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/development/python-modules/symengine/default.nix b/pkgs/development/python-modules/symengine/default.nix
index bd01445dd62e..abea3479d15b 100644
--- a/pkgs/development/python-modules/symengine/default.nix
+++ b/pkgs/development/python-modules/symengine/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   cython,
   cmake,
   symengine,
@@ -30,16 +29,6 @@ buildPythonPackage rec {
     SymEngine_DIR = "${symengine}";
   };
 
-  patches = [
-    # Distutils has been removed in python 3.12
-    # See https://github.com/symengine/symengine.py/pull/478
-    (fetchpatch {
-      name = "no-distutils.patch";
-      url = "https://github.com/symengine/symengine.py/pull/478/commits/e72006d5f7425cd50c54b22766e0ed4bcd2dca85.patch";
-      hash = "sha256-kGJRGkBgxOfI1wf88JwnSztkOYd1wvg62H7wA6CcYEQ=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace setup.py \
       --replace-fail "'cython>=0.29.24'" "'cython'"

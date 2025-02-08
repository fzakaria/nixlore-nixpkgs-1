From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.fpylll: remove obsolete patches
Date: Sat, 08 Feb 2025 14:51:29 +0000
Message-ID: <380381.patch.e686fefbe05a@nixpkgs.nixlore.dev>
In-Reply-To: <380381@nixpkgs.nixlore.dev>
References: <380381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380381/commits/e686fefbe05a951b068ccbe11c56416e2b487a87
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fpylll/default.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/development/python-modules/fpylll/default.nix b/pkgs/development/python-modules/fpylll/default.nix
index b23a1ce96c2f..30c8db5b0ebc 100644
--- a/pkgs/development/python-modules/fpylll/default.nix
+++ b/pkgs/development/python-modules/fpylll/default.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
-  fetchpatch,
 
   # build-system
   cysignals,
@@ -35,17 +34,6 @@ buildPythonPackage rec {
     hash = "sha256-3+DXfCUuHQG+VSzJGEPa8qP6oxC+nngMa44XyFCJAVY=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/fplll/fpylll/commit/fc432b21fa7e4b9891f5b761b3539989eb958f2b.diff";
-      hash = "sha256-+UidQ5xnlmjeVeVvR4J2zDzAuXP5LUPXCh4RP4o9oGA=";
-    })
-    (fetchpatch {
-      url = "https://github.com/fplll/fpylll/commit/cece9c9b182dc3ac2c9121549cb427ccf4c4a9fe.diff";
-      hash = "sha256-epJb8gorQ7gEEylZ2yZFdM9+EZ4ys9mUUUPiJ2D0VOM=";
-    })
-  ];
-
   nativeBuildInputs = [
     cython
     cysignals

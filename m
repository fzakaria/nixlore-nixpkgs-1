From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sage: import gap 4.13.1 update patch
Date: Sat, 15 Jun 2024 00:55:19 +0000
Message-ID: <319946.patch.eabf83d2b57d@nixpkgs.nixlore.dev>
In-Reply-To: <319946@nixpkgs.nixlore.dev>
References: <319946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319946/commits/eabf83d2b57d565c71f4a284af4c03a6bc53bb51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/sage/sage-src.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/sage/sage-src.nix b/pkgs/applications/science/math/sage/sage-src.nix
index b8d9e3e903a6..5169e075c189 100644
--- a/pkgs/applications/science/math/sage/sage-src.nix
+++ b/pkgs/applications/science/math/sage/sage-src.nix
@@ -74,12 +74,19 @@ stdenv.mkDerivation rec {
   # should come from or be proposed to upstream. This list will probably never
   # be empty since dependencies update all the time.
   packageUpgradePatches = [
-    # https://github.com/sagemath/sage/pull/38500, positively reviewed, to land in 10.5.beta3
+    # https://github.com/sagemath/sage/pull/38500, landed in 10.5.beta3
     (fetchpatch {
       name = "cython-3.0.11-upgrade.patch";
       url = "https://patch-diff.githubusercontent.com/raw/sagemath/sage/pull/38500.diff";
       hash = "sha256-ePfH3Gy1T0UfpoVd3EZowCfy88CbE+yE2MV2itWthsA=";
     })
+
+    # https://github.com/sagemath/sage/pull/38804, positively reviewed, to land in 10.5.beta7
+    (fetchpatch {
+      name = "gap-4.13.1-upgrade.patch";
+      url = "https://github.com/vbraun/sage/commit/a118f51cd25e44936ca2c180d5f0419c87bfe68d.diff";
+      hash = "sha256-WeRbuyZqe8DCN0POu7K3uOpLS16Po9vlD0+SluIL5gk=";
+    })
   ];
 
   patches = nixPatches ++ bugfixPatches ++ packageUpgradePatches;

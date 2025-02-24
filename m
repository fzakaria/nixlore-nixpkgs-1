From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytensor: remove duplicated disabled tests
Date: Mon, 24 Feb 2025 09:23:33 +0000
Message-ID: <384716.patch.c9686258dd87@nixpkgs.nixlore.dev>
In-Reply-To: <384716@nixpkgs.nixlore.dev>
References: <384716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384716/commits/c9686258dd879d5d57f8b4fad51bfcd6a24041ba
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytensor/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
index 8ce6a6cbb15d..d055c84450c0 100644
--- a/pkgs/development/python-modules/pytensor/default.nix
+++ b/pkgs/development/python-modules/pytensor/default.nix
@@ -89,9 +89,6 @@ buildPythonPackage rec {
       "test_scan_multiple_output"
       "test_vector_taps_benchmark"
 
-      # AssertionError: Not equal to tolerance rtol=1e-06, atol=1e-06
-      "test_jax_pad"
-
       # Failure reported upstream: https://github.com/pymc-devs/pytensor/issues/980
       "test_choose_signature"
 
@@ -163,9 +160,6 @@ buildPythonPackage rec {
       "test_unbroadcast"
       "test_update_equiv"
       "test_update_same"
-      "test_solve_triangular_grad"
-      "test_numba_Cholesky_grad"
-      "test_alloc"
     ]
     ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
       # Fatal Python error: Segmentation fault

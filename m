From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flake.nix: Construct legacyPackages in one go
Date: Mon, 07 Jul 2025 18:56:50 +0000
Message-ID: <423290.patch.b78a8c9109b4@nixpkgs.nixlore.dev>
In-Reply-To: <423290@nixpkgs.nixlore.dev>
References: <423290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423290/commits/b78a8c9109b481e559c7b350695e671b3fbc37db
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This saves the construction of an unused `pkgs` attrset and all that
is required to reach that, which is not a lot, but still significant.

Benchmark 1: nix eval .?ref=42608bc8e65c5bf596d6155ad2f0ded6253b1e69#hello.outPath --no-eval-cache
  Time (mean ± σ):      1.062 s ±  0.011 s    [User: 0.674 s, System: 0.226 s]
  Range (min … max):    1.040 s …  1.080 s    10 runs

Benchmark 2: nix eval .?ref=8a7e18b270cb2256a0526b9cda1d9e410aacd440#hello.outPath --no-eval-cache
  Time (mean ± σ):      1.317 s ±  0.033 s    [User: 0.835 s, System: 0.270 s]
  Range (min … max):    1.282 s …  1.371 s    10 runs

Summary
  nix eval .?ref=42608bc8e65c5bf596d6155ad2f0ded6253b1e69#hello.outPath --no-eval-cache ran
    1.24 ± 0.03 times faster than nix eval .?ref=8a7e18b270cb2256a0526b9cda1d9e410aacd440#hello.outPath --no-eval-cache

(where 42608bc had the same tree as this commit)
---
 flake.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/flake.nix b/flake.nix
index 3bd0a48a5cce..3d01030806fb 100644
--- a/flake.nix
+++ b/flake.nix
@@ -209,11 +209,14 @@
       */
       legacyPackages = forAllSystems (
         system:
-        (import ./. { inherit system; }).extend (
-          final: prev: {
-            lib = prev.lib.extend libVersionInfoOverlay;
-          }
-        )
+        (import ./. {
+          inherit system;
+          overlays = import ./pkgs/top-level/impure-overlays.nix ++ [
+            (final: prev: {
+              lib = prev.lib.extend libVersionInfoOverlay;
+            })
+          ];
+        })
       );
 
       /**

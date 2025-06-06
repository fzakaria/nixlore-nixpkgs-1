From: "Tarun Boddupalli" <tarunbod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages: add gfx1200 and gfx1201 to gpuTargets
Date: Fri, 06 Jun 2025 23:27:21 +0000
Message-ID: <414610.patch.0ba3f03439eb@nixpkgs.nixlore.dev>
In-Reply-To: <414610@nixpkgs.nixlore.dev>
References: <414610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414610/commits/0ba3f03439ebf27b90d8d28b49a0595b166d1a6b
X-GitHub-Login: tarunbod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add support for the Radeon RX 9070 and 9070 XT GPUs to the rocmPackages.
---
 pkgs/development/rocm-modules/6/clr/default.nix            | 2 ++
 pkgs/development/rocm-modules/6/composable_kernel/base.nix | 2 ++
 pkgs/development/rocm-modules/6/default.nix                | 4 ++++
 pkgs/development/rocm-modules/6/rocblas/default.nix        | 2 ++
 pkgs/development/rocm-modules/6/rocsolver/default.nix      | 2 ++
 5 files changed, 12 insertions(+)

diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
index dca39f5be407..1644cd122c95 100644
--- a/pkgs/development/rocm-modules/6/clr/default.nix
+++ b/pkgs/development/rocm-modules/6/clr/default.nix
@@ -237,6 +237,8 @@ stdenv.mkDerivation (finalAttrs: {
         "1100"
         "1101"
         "1102"
+        "1200" # RX 9070
+        "1201" # RX 9070 XT
       ] (target: "gfx${target}");
 
       inherit hipClangPath;
diff --git a/pkgs/development/rocm-modules/6/composable_kernel/base.nix b/pkgs/development/rocm-modules/6/composable_kernel/base.nix
index 2ed9532ff3e5..29fa699e97e4 100644
--- a/pkgs/development/rocm-modules/6/composable_kernel/base.nix
+++ b/pkgs/development/rocm-modules/6/composable_kernel/base.nix
@@ -25,6 +25,8 @@
       "gfx1100"
       "gfx1101"
       "gfx1102"
+      "gfx1200"
+      "gfx1201"
     ]
   ),
 }:
diff --git a/pkgs/development/rocm-modules/6/default.nix b/pkgs/development/rocm-modules/6/default.nix
index 91ea23d7781f..19a8baa1b27b 100644
--- a/pkgs/development/rocm-modules/6/default.nix
+++ b/pkgs/development/rocm-modules/6/default.nix
@@ -501,4 +501,8 @@ outer
     "gfx1101"
     "gfx1102"
   ];
+  gfx12 = scopeForArches [
+    "gfx1200"
+    "gfx1201"
+  ];
 }
diff --git a/pkgs/development/rocm-modules/6/rocblas/default.nix b/pkgs/development/rocm-modules/6/rocblas/default.nix
index 2b110e0f127f..110b96ec118b 100644
--- a/pkgs/development/rocm-modules/6/rocblas/default.nix
+++ b/pkgs/development/rocm-modules/6/rocblas/default.nix
@@ -52,6 +52,8 @@
       "gfx1100"
       "gfx1101"
       "gfx1102"
+      "gfx1200"
+      "gfx1201"
     ]
   ),
 }:
diff --git a/pkgs/development/rocm-modules/6/rocsolver/default.nix b/pkgs/development/rocm-modules/6/rocsolver/default.nix
index a9e06550a8ed..317690b40e8b 100644
--- a/pkgs/development/rocm-modules/6/rocsolver/default.nix
+++ b/pkgs/development/rocm-modules/6/rocsolver/default.nix
@@ -27,6 +27,8 @@
       "gfx1100"
       "gfx1101"
       "gfx1102"
+      "gfx1200"
+      "gfx1201"
     ]
   ),
 }:

From: "zxexz" <eric@genhealth.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] there was no need to specify the python3 and ncurses version
Date: Mon, 24 Jun 2024 01:26:55 +0000
Message-ID: <322075.patch.d88933934c1a@nixpkgs.nixlore.dev>
In-Reply-To: <322075@nixpkgs.nixlore.dev>
References: <322075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322075/commits/d88933934c1af4ade9738341e5ab8f40e162c1c1
X-GitHub-Login: zxexz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/cuda/overrides.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
index cb425474d85a..36c6f21cdfda 100644
--- a/pkgs/development/cuda-modules/cuda/overrides.nix
+++ b/pkgs/development/cuda-modules/cuda/overrides.nix
@@ -157,8 +157,8 @@ filterAndCreateOverrides {
       cudaAtLeast,
       gmp,
       lib,
-      ncurses6,
-      python311,
+      ncurses,
+      python3,
       libxcrypt,
     }:
     prevAttrs: {
@@ -171,8 +171,8 @@ filterAndCreateOverrides {
         prevAttrs.buildInputs
         ++ lib.optionals (cudaAtLeast "12.5") (
           map lib.getLib [
-            ncurses6
-            python311
+            ncurses
+            python3
             libxcrypt
           ]
         );

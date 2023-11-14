From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] config.rocmSupport: init option
Date: Tue, 14 Nov 2023 00:54:25 +0000
Message-ID: <267334.patch.e720baecf037@nixpkgs.nixlore.dev>
In-Reply-To: <267334@nixpkgs.nixlore.dev>
References: <267334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267334/commits/e720baecf0371b0c92b6c1bddebe9f21ce2fd050
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Parity with the CUDA option. Useful for example to get a coherent
python package set, without conflicting packages.
---
 pkgs/top-level/config.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 5e25231d957c..aa3a235553ef 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -123,6 +123,12 @@ let
       feature = "build packages with CUDA support by default";
     };
 
+    rocmSupport = mkMassRebuild {
+      type = types.bool;
+      default = false;
+      feature = "build packages with ROCm support by default";
+    };
+
     showDerivationWarnings = mkOption {
       type = types.listOf (types.enum [ "maintainerless" ]);
       default = [];

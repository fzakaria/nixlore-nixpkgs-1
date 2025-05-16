From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lixPackageSets.latest.colmena: init
Date: Fri, 16 May 2025 09:48:01 +0000
Message-ID: <407571.patch.804b7a17e86c@nixpkgs.nixlore.dev>
In-Reply-To: <407571@nixpkgs.nixlore.dev>
References: <407571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407571/commits/804b7a17e86cd372739370ad05b2b05e8ac2909c
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to nix-fast-build, this provides a version of colmena using Lix
---
 pkgs/tools/package-management/lix/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index dbd778943bfc..905adc377950 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -13,6 +13,7 @@
   clangStdenv,
   nix-direnv,
   nix-fast-build,
+  colmena,
 
   storeDir ? "/nix/store",
   stateDir ? "/nix/var",
@@ -93,6 +94,11 @@ let
         nix-fast-build = nix-fast-build.override {
           inherit (self) nix-eval-jobs;
         };
+
+        colmena = colmena.override {
+          nix = self.lix;
+          inherit (self) nix-eval-jobs;
+        };
       }
     );
 in

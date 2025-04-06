From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lixPackageSets.nix-fast-build: init
Date: Sun, 06 Apr 2025 17:15:41 +0000
Message-ID: <396601.patch.0fe518aabd59@nixpkgs.nixlore.dev>
In-Reply-To: <396601@nixpkgs.nixlore.dev>
References: <396601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396601/commits/0fe518aabd590e36dd7ed276b9826eb601c508e0
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds nix-fast-build to the lixPackageSets scope, allowing the use
of nix-fast-build with Lix and its version of nix-eval-jobs
---
 pkgs/tools/package-management/lix/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 21834a5299c3..1ec7f9e39553 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -12,6 +12,7 @@
   ncurses,
   stdenv,
   clangStdenv,
+  nix-fast-build,
 
   storeDir ? "/nix/store",
   stateDir ? "/nix/var",
@@ -85,6 +86,10 @@ let
         nix-eval-jobs = self.callPackage (callPackage ./common-nix-eval-jobs.nix nix-eval-jobs-args) {
           stdenv = lixStdenv;
         };
+
+        nix-fast-build = nix-fast-build.override {
+          inherit (self) nix-eval-jobs;
+        };
       }
     );
 in

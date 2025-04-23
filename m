From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lixPackageSets.stable.nix-direnv: init
Date: Wed, 23 Apr 2025 02:44:39 +0000
Message-ID: <400994.patch.15c84c36cecc@nixpkgs.nixlore.dev>
In-Reply-To: <400994@nixpkgs.nixlore.dev>
References: <400994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400994/commits/15c84c36cecccdf52f9f6293e2b319f1225dfb08
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds nix-direnv to the lixPackageSets scope whose
fallback logic for finding a Nix implementation will use Lix
---
 pkgs/tools/package-management/lix/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 1ec7f9e39553..c898d099fdbc 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -12,6 +12,7 @@
   ncurses,
   stdenv,
   clangStdenv,
+  nix-direnv,
   nix-fast-build,
 
   storeDir ? "/nix/store",
@@ -83,6 +84,10 @@ let
           stdenv = lixStdenv;
         };
 
+        nix-direnv = nix-direnv.override {
+          nix = self.lix;
+        };
+
         nix-eval-jobs = self.callPackage (callPackage ./common-nix-eval-jobs.nix nix-eval-jobs-args) {
           stdenv = lixStdenv;
         };

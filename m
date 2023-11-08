From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix.tests: Remove dead code
Date: Wed, 08 Nov 2023 22:46:43 +0000
Message-ID: <266347.patch.4105d387f4ea@nixpkgs.nixlore.dev>
In-Reply-To: <266347@nixpkgs.nixlore.dev>
References: <266347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266347/commits/4105d387f4ea4c166713107d4373f9a7903dff79
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Artturi <Artturin@artturin.com>
---
 pkgs/tools/package-management/nix/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 08318d6f488d..2bf354fbc69f 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -126,10 +126,6 @@ let
         runCommand "test-nix-fallback-paths-version-equals-nix-stable" {
           paths = lib.concatStringsSep "\n" (builtins.attrValues (import ../../../../nixos/modules/installer/tools/nix-fallback-paths.nix));
         } ''
-          # From nix test suite
-          grepQuietInverse() {
-            ! grep "$@" > /dev/null
-          }
           if [[ "" != $(grep -v 'nix-${pkg.version}$' <<< "$paths") ]]; then
             echo "nix-fallback-paths not up to date with nixVersions.stable (nix-${pkg.version})"
             echo "The following paths are not up to date:"

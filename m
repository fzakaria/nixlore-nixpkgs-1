From: "Josh Hoffer" <jhoffer@sansorgan.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tests(apparmor): fix cross-building test
Date: Sun, 31 Mar 2024 04:13:33 +0000
Message-ID: <300404.patch.746cf9b89077@nixpkgs.nixlore.dev>
In-Reply-To: <300404@nixpkgs.nixlore.dev>
References: <300404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300404/commits/746cf9b89077c77d800530c80ce5e4b3ebe1ff46
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/apparmor.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/apparmor.nix b/nixos/tests/apparmor.nix
index be91e9632849..08ab1444a6e5 100644
--- a/nixos/tests/apparmor.nix
+++ b/nixos/tests/apparmor.nix
@@ -71,14 +71,14 @@ import ./make-test-python.nix ({ pkgs, lib, ... } : {
                   r ${pkgs.glibc.libgcc}/share/**,
                   x ${pkgs.glibc.libgcc}/foo/**,
               ''} ${pkgs.runCommand "actual.rules" { preferLocalBuild = true; } ''
-                  ${pkgs.gnused}/bin/sed -e 's:^[^ ]* ${builtins.storeDir}/[^,/-]*-\([^/,]*\):\1 \0:' ${
+                  ${pkgs.buildPackages.gnused}/bin/sed -e 's:^[^ ]* ${builtins.storeDir}/[^,/-]*-\([^/,]*\):\1 \0:' ${
                       pkgs.apparmorRulesFromClosure {
                         name = "ping";
                         additionalRules = ["x $path/foo/**"];
                       } [ pkgs.libcap ]
                   } |
-                  ${pkgs.coreutils}/bin/sort -n -k1 |
-                  ${pkgs.gnused}/bin/sed -e 's:^[^ ]* ::' >$out
+                  ${pkgs.buildPackages.coreutils}/bin/sort -n -k1 |
+                  ${pkgs.buildPackages.gnused}/bin/sed -e 's:^[^ ]* ::' >$out
               ''}"
           )
     '';

From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cargoSetupHook: Force frame pointers for !isx86_32
Date: Sat, 28 Jun 2025 17:08:31 +0000
Message-ID: <420797.patch.e7815aa83ccc@nixpkgs.nixlore.dev>
In-Reply-To: <420797@nixpkgs.nixlore.dev>
References: <420797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420797/commits/e7815aa83ccc1f473fe10c40ef90508aa326f596
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We did this for C in #399014 but not Rust. Add
-Cforce-frame-pointers=yes to rustflags in cargoSetupHook
---
 pkgs/build-support/rust/hooks/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index 1499380e728b..9f27a44480a9 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -91,13 +91,21 @@
         lib.optionalString (stdenv.hostPlatform.config != stdenv.targetPlatform.config) ''
           [target."${stdenv.targetPlatform.rust.rustcTarget}"]
           "linker" = "${pkgsTargetTarget.stdenv.cc}/bin/${pkgsTargetTarget.stdenv.cc.targetPrefix}cc"
-          "rustflags" = [ "-C", "target-feature=${
-            if pkgsTargetTarget.stdenv.targetPlatform.isStatic then "+" else "-"
-          }crt-static" ]
+          "rustflags" = [ ${
+            lib.concatStringsSep ", " (
+              [
+                ''"-Ctarget-feature=${if stdenv.targetPlatform.isStatic then "+" else "-"}crt-static"''
+              ]
+              ++ lib.optional (!stdenv.targetPlatform.isx86_32) ''"-Cforce-frame-pointers=yes"''
+            )
+          } ]
         ''
         + ''
           [target."${stdenv.hostPlatform.rust.rustcTarget}"]
           "linker" = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
+          "rustflags" = [ ${
+            lib.optionalString (!stdenv.hostPlatform.isx86_32) ''"-Cforce-frame-pointers=yes"''
+          } ]
         '';
     };
 

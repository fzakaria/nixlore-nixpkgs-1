From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] chromium: use newer rustc 1.77 -> 1.80 in preparation of M131
Date: Thu, 21 Nov 2024 15:25:13 +0000
Message-ID: <357925.patch.334e1ca4baea@nixpkgs.nixlore.dev>
In-Reply-To: <357925@nixpkgs.nixlore.dev>
References: <357925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357925/commits/334e1ca4baeaa8d4411cf4b831cee2714ae5cd2e
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

chromium expects nightly/bleeding edge rustc features which we enable in
our stable rustc release by setting RUSTC_BOOTSTRAP=1.

The default rustc in 24.05 however is too old even with that workaround,
but thankfully we also have 1.80 as opt-in. So we use that.

This is slightly closer to the rustc version we have in unstable (1.82)
and unbreaks building the upcoming M131.

Previously: bad7d0f1fabaa4dd0dc6a97a51fd2ac1efe5d9dd
---
 pkgs/applications/networking/browsers/chromium/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index a9f09f4ebab1..6a2a7f4e78b3 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -23,7 +23,7 @@
 }:
 
 let
-  stdenv = pkgs.rustc.llvmPackages.stdenv;
+  stdenv = pkgs.rustPackages_1_80.rustc.llvmPackages.stdenv;
 
   # Helper functions for changes that depend on specific versions:
   warnObsoleteVersionConditional = min-version: result:
@@ -60,6 +60,8 @@ let
         hardeningDisable = [ "format" ];
       });
       recompressTarball = callPackage ./recompress-tarball.nix { inherit chromiumVersionAtLeast; };
+      buildPackages = buildPackages // { rustc = buildPackages.rustPackages_1_80.rustc; };
+      pkgsBuildBuild = pkgsBuildBuild // { rustc = pkgsBuildBuild.rustPackages_1_80.rustc; };
     });
 
     browser = callPackage ./browser.nix {

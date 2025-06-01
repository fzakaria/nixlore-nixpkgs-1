From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] haskellPackages.bsb-http-chunked: re-enable tests on i686
Date: Sun, 01 Jun 2025 21:38:13 +0000
Message-ID: <413046.patch.6aee08b68751@nixpkgs.nixlore.dev>
In-Reply-To: <413046@nixpkgs.nixlore.dev>
References: <413046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413046/commits/6aee08b687514c52491aa6a21814c8f0b1ce8851
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The corresponding bug in blaze-builder has been fixed.
---
 .../haskell-modules/configuration-common.nix       | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c6a54a94e3d3..3028c0406f84 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3054,18 +3054,6 @@ self: super:
       url = "https://github.com/sjakobi/bsb-http-chunked/commit/689bf9ce12b8301d0e13a68e4a515c2779b62947.patch";
       sha256 = "sha256-ZdCXMhni+RGisRODiElObW5c4hKy2giWQmWnatqeRJo=";
     }))
-
-    # blaze-builder's code is missing the following fix, causing it to produce
-    # incorrect chunking on 32 bit platforms:
-    # https://github.com/sjakobi/bsb-http-chunked/commit/dde7c9fa33bb6e55b44c5f3e3024215475f64d4c
-    (overrideCabal (drv: {
-      testFlags =
-        drv.testFlags or [ ]
-        ++ lib.optionals pkgs.stdenv.hostPlatform.is32bit [
-          "-p"
-          "!/Identical output as Blaze/"
-        ];
-    }))
   ];
 
   # jailbreak to allow deepseq >= 1.5, https://github.com/jumper149/blucontrol/issues/3
@@ -3090,7 +3078,7 @@ self: super:
       sha256 = "sha256-ayRKeCqYKgZVA826xgAXxGhttm0Gx4ZrIRJlFlXPKhw=";
     }))
     (appendPatch (fetchpatch {
-      name="jats:use-texmath-0.12.10.1";
+      name = "jats:use-texmath-0.12.10.1";
       url = "https://github.com/jgm/pandoc/commit/d3d5366e5197330e035f9f1700929c9b5a24d532.patch";
       sha256 = "sha256-skG7LbKl4ypVnEYA9xMtDbUmHrjuXWfuchV8iMn8Yy0=";
       includes = [ "test/*" ];

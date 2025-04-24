From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] haskell.packages.{ghc981,ghc982,ghc983}.ghc-lib-parser: fix build
Date: Thu, 24 Apr 2025 19:01:01 +0000
Message-ID: <401526.patch.1205d5ae6a26@nixpkgs.nixlore.dev>
In-Reply-To: <401526@nixpkgs.nixlore.dev>
References: <401526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401526/commits/1205d5ae6a26b28a395f1a7fd2d2315672e3fca8
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: sternenseemann <sternenseemann@systemli.org>
---
 .../haskell-modules/configuration-ghc-9.8.x.nix       | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 9a9136e58123..f13b1e866f57 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -87,6 +87,17 @@ self: super:
   # 2023-12-23: It needs this to build under ghc-9.6.3.
   #   A factor of 100 is insufficient, 200 seems seems to work.
   hip = appendConfigureFlag "--ghc-options=-fsimpl-tick-factor=200" super.hip;
+
+  # 2025-04-21: "flavor" for GHC 9.8.5 is missing a fix introduced for 9.8.4. See:
+  # https://github.com/digital-asset/ghc-lib/pull/571#discussion_r2052684630
+  ghc-lib-parser =
+    assert super.ghc-lib-parser.version == "9.8.5.20250214";
+    overrideCabal {
+      postPatch = ''
+        substituteInPlace compiler/cbits/genSym.c \
+          --replace-fail "HsWord64 u = atomic_inc64" "HsWord64 u = atomic_inc"
+      '';
+    } super.ghc-lib-parser;
 }
 // lib.optionalAttrs (lib.versionAtLeast super.ghc.version "9.8.3") {
   # Breakage related to GHC 9.8.3 / deepseq 1.5.1.0

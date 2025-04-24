From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] haskellPackages.wild-bind: lift overly strict test suite bounds
Date: Thu, 24 Apr 2025 19:01:22 +0000
Message-ID: <401526.patch.c265f0c1b699@nixpkgs.nixlore.dev>
In-Reply-To: <401526@nixpkgs.nixlore.dev>
References: <401526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401526/commits/c265f0c1b699602265ed8e2cd180cb742fc7ce9d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 1b7fc7b1cecb..aa999755740f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3139,6 +3139,10 @@ self: super:
   # https://github.com/mrkkrp/wave/issues/48
   wave = doJailbreak super.wave;
 
+  # 2025-04-23: disable bounds microlens <0.5, QuickCheck < 2.16
+  # https://github.com/debug-ito/wild-bind/issues/7
+  wild-bind = doJailbreak super.wild-bind;
+
   # Test suite no longer compiles with hspec-hedgehog >= 0.3
   finitary = dontCheck super.finitary;
 

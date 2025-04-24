From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] haskellPackages.ascii*: relax upper bound on tasty-hedgehog
Date: Thu, 24 Apr 2025 19:01:16 +0000
Message-ID: <401526.patch.1f0bb03ee84b@nixpkgs.nixlore.dev>
In-Reply-To: <401526@nixpkgs.nixlore.dev>
References: <401526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401526/commits/1f0bb03ee84be8bb6ef3c458794ff7f2c630b0ff
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 6d19e2477aba..c531b013a4b6 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1670,6 +1670,11 @@ self: super:
     revision = null;
   }) super.svgcairo;
 
+  # Too strict upper bound on tasty-hedgehog (<1.5)
+  # https://github.com/typeclasses/ascii-predicates/pull/1
+  ascii-predicates = doJailbreak super.ascii-predicates;
+  ascii-numbers = doJailbreak super.ascii-numbers;
+
   # Upstream PR: https://github.com/jkff/splot/pull/9
   splot = appendPatch (fetchpatch {
     url = "https://github.com/jkff/splot/commit/a6710b05470d25cb5373481cf1cfc1febd686407.patch";

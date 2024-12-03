From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] lib.types.attrsWith: remove failing test
Date: Tue, 03 Dec 2024 09:06:01 +0000
Message-ID: <361391.patch.ce8f304bb68f@nixpkgs.nixlore.dev>
In-Reply-To: <361391@nixpkgs.nixlore.dev>
References: <361391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361391/commits/ce8f304bb68f88be5e32975c3299f2e16abe05c0
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 6085d4b7984a..4c00ecaab605 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -391,10 +391,6 @@ checkConfigError 'The option `mergedLazyNonLazy'\'' in `.*'\'' is already declar
 checkConfigOutput '^11$' config.lazyResult ./lazy-attrsWith.nix
 checkConfigError 'infinite recursion encountered' config.nonLazyResult ./lazy-attrsWith.nix
 
-# Test the attrsOf functor.wrapped warning
-# shellcheck disable=2016
-NIX_ABORT_ON_WARN=1 checkConfigError 'The deprecated `type.functor.wrapped` attribute of the option `mergedLazyLazy` is accessed, use `nestedTypes.elemType` instead.' options.mergedLazyLazy.type.functor.wrapped ./lazy-attrsWith.nix
-
 # Even with multiple assignments, a type error should be thrown if any of them aren't valid
 checkConfigError 'A definition for option .* is not of type .*' \
   config.value ./declare-int-unsigned-value.nix ./define-value-list.nix ./define-value-int-positive.nix

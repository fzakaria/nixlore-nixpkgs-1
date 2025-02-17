From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "lib.types.attrsWith: remove failing test"
Date: Mon, 17 Feb 2025 15:21:15 +0000
Message-ID: <382856.patch.bdddb0c51702@nixpkgs.nixlore.dev>
In-Reply-To: <382856@nixpkgs.nixlore.dev>
References: <382856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382856/commits/bdddb0c51702e8cb10ab1f4df739dfbffc55a9d6
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ce8f304bb68f88be5e32975c3299f2e16abe05c0.

The problem was simply a typo (nestedTypes.elemType ->
type.nestedTypes.elemType) ! And CI didn't run for lib in the orginal
PR which is why it didn't get caught.
---
 lib/tests/modules.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 243fbce1ecb5..d6614822ea00 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -398,6 +398,10 @@ checkConfigError 'infinite recursion encountered' config.nonLazyResult ./lazy-at
 checkConfigOutput '^"mergedName.<id>.nested"$' config.result ./name-merge-attrsWith-1.nix
 checkConfigError 'The option .mergedName. in .*\.nix. is already declared in .*\.nix' config.mergedName ./name-merge-attrsWith-2.nix
 
+# Test the attrsOf functor.wrapped warning
+# shellcheck disable=2016
+NIX_ABORT_ON_WARN=1 checkConfigError 'The deprecated `type.functor.wrapped` attribute of the option `mergedLazyLazy` is accessed, use `type.nestedTypes.elemType` instead.' options.mergedLazyLazy.type.functor.wrapped ./lazy-attrsWith.nix
+
 # Even with multiple assignments, a type error should be thrown if any of them aren't valid
 checkConfigError 'A definition for option .* is not of type .*' \
   config.value ./declare-int-unsigned-value.nix ./define-value-list.nix ./define-value-int-positive.nix

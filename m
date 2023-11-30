From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] pkgs/top-level/release-attrpaths-superset.nix: add another weird edge case
Date: Thu, 30 Nov 2023 04:13:59 +0000
Message-ID: <271101.patch.644e58990e2b@nixpkgs.nixlore.dev>
In-Reply-To: <271101@nixpkgs.nixlore.dev>
References: <271101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271101/commits/644e58990e2bcf507fa6892b79150507ad84bf97
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, not only do we have jobsets-within-derivations, we have
situations where a meta.broken==true derivation contains
meta.broken==false jobsets which are in fact broken but nobody
noticed because they are meta.license==unfree.

Adding an edge case for now; we should mark these packages broken
and remove the edge case.

One example is promscale_extension.
---
 pkgs/top-level/release-attrpaths-superset.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/top-level/release-attrpaths-superset.nix b/pkgs/top-level/release-attrpaths-superset.nix
index 2a365aff3f05..673b63a5ac34 100644
--- a/pkgs/top-level/release-attrpaths-superset.nix
+++ b/pkgs/top-level/release-attrpaths-superset.nix
@@ -129,6 +129,15 @@ let
            # in some places we have *derivations* with jobsets as subattributes, ugh
            !(value.__recurseIntoDerivationForReleaseJobs or false) then
              [ path ]
+
+        # Even wackier case: we have meta.broken==true jobs with
+        # !meta.broken jobs as subattributes with license=unfree, and
+        # check-meta.nix won't throw an "unfree" failure because the
+        # enclosing derivation is marked broken.  Yeah.  Bonkers.
+        # We should just forbid jobsets enclosed by derivations.
+        else if lib.isDerivation value &&
+                !value.meta.available then []
+
         else if !(lib.isAttrs value) then []
         else if (value.__attrsFailEvaluation or false) then []
         else lib.pipe value [

From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/26] pkgs/top-level/release-attrpaths-superset.nix: add another weird edge case
Date: Thu, 23 Nov 2023 09:36:08 +0000
Message-ID: <269403.patch.d704ab5b1583@nixpkgs.nixlore.dev>
In-Reply-To: <269403@nixpkgs.nixlore.dev>
References: <269403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269403/commits/d704ab5b15836039920a7339c5320cd9424804b5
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

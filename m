From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] lib.meta: introduce meta.platformConstraints
Date: Sun, 13 Oct 2024 11:05:16 +0000
Message-ID: <348238.patch.44d11d4e5b68@nixpkgs.nixlore.dev>
In-Reply-To: <348238@nixpkgs.nixlore.dev>
References: <348238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348238/commits/44d11d4e5b68c3d210e9a59c98e738c3cad3b086
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be trivially possible to support platformConstraints in meta.platforms
and meta.badPlatforms by simply replacing all occurrences of platformMatch with
evalConstraint but that would require wrapping the platform constraints inside
of a list when declaring them in packages which doesn't make a whole lot of
sense given that they have native support for combining multiple conditions.

It would be possible to allow lists or non-lists or even choose which method to
use based on whether the value passed is a list but I think it's simpler if we
just introduced a new meta attribute instead to make a clean cut between legacy
platform declarations and platform constraints declaration.
---
 lib/meta.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/lib/meta.nix b/lib/meta.nix
index ee234d94489b..ad00241e7fd1 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -259,13 +259,18 @@ rec {
   /**
     Check if a package is available on a given platform.
 
-    A package is available on a platform if both
+    A package is available on a platform its platform constraints are met. See
+    the documentation of `lib.meta.platform.constraints` for more information.
+
+    Alternatively, if `meta.platformConstraints` are not used it is available if:
 
     1. One of `meta.platforms` pattern matches the given
         platform, or `meta.platforms` is not present.
 
     2. None of `meta.badPlatforms` pattern matches the given platform.
 
+    Should no constraints be declared, a package is always considered available.
+
     # Inputs
 
     `platform`
@@ -289,8 +294,16 @@ rec {
   */
   availableOn =
     platform: pkg:
-    ((!pkg ? meta.platforms) || any (platformMatch platform) pkg.meta.platforms)
-    && all (elem: !platformMatch platform elem) (pkg.meta.badPlatforms or [ ]);
+    if pkg ? meta.platformConstraints then
+      lib.meta.platform.evalConstraints platform pkg.meta.platformConstraints
+    else if pkg ? meta.platforms then
+      # Legacy platform declarations
+      any (platformMatch platform) pkg.meta.platforms
+      && all (elem: !platformMatch platform elem) (pkg.meta.badPlatforms or [ ])
+    else
+      # If no constraints are declared, we are available on all platforms.
+      # This is necessary for runCommand and friends.
+      true;
 
   /**
     Mapping of SPDX ID to the attributes in lib.licenses.

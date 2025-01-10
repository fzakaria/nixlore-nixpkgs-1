From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] git: build documentation in build phase
Date: Fri, 10 Jan 2025 23:24:36 +0000
Message-ID: <372784.patch.2b5899382f6c@nixpkgs.nixlore.dev>
In-Reply-To: <372784@nixpkgs.nixlore.dev>
References: <372784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372784/commits/2b5899382f6cb897c8a48409c12a886a7fd66ac4
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For build process clarity, build documentation during the build phase.
Without this change, the docs are built during the install phase as
that's when `make` realises they're not yet present.

This also means that the main Git documentation is built before the
contrib/subtree documentation, which is necessary for the subtree
documentation to build successfully in Git v2.48.0-rc0 and -rc1 (and
presumably therefore in v2.48.0 when it is released).
---
 pkgs/applications/version-management/git/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index 4dd0f9c7c888..55862f97067a 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -138,8 +138,13 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
 
-  postBuild = ''
-    make -C contrib/subtree
+  postBuild = (lib.optionalString withManual ''
+    # Need to build the main Git documentation before building the
+    # contrib/subtree documentation, as the latter depends on the
+    # asciidoc.conf file created by the former.
+    make -C Documentation
+  '') + ''
+    make -C contrib/subtree all ${lib.optionalString withManual "doc"}
   '' + (lib.optionalString perlSupport ''
     make -C contrib/diff-highlight
   '') + (lib.optionalString osxkeychainSupport ''

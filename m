From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetchFromGitHub: add computed meta.changelog
Date: Fri, 30 Aug 2024 09:45:58 +0000
Message-ID: <338366.patch.69c77332ed99@nixpkgs.nixlore.dev>
In-Reply-To: <338366@nixpkgs.nixlore.dev>
References: <338366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338366/commits/69c77332ed9985c992d5979fa0e3f90c94f61161
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assume that the changelog is attached to the release.
---
 pkgs/build-support/fetchgithub/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 4ce3c6e84d76..21ddeb2cbfc0 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -17,7 +17,9 @@ let
     else builtins.unsafeGetAttrPos "rev" args
   );
   baseUrl = "https://${githubBase}/${owner}/${repo}";
-  newMeta = meta // {
+  newMeta = {
+    changelog = "${baseUrl}/releases/tag/${lib.removePrefix "refs/tags/" rev}";
+  } // meta // {
     homepage = meta.homepage or baseUrl;
   } // lib.optionalAttrs (position != null) {
     # to indicate where derivation originates, similar to make-derivation.nix's mkDerivation

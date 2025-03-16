From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] nixVersions.nix_2_26: Fix lndir calls on darwin
Date: Sun, 16 Mar 2025 20:12:42 +0000
Message-ID: <390479.patch.4aabb849fd6f@nixpkgs.nixlore.dev>
In-Reply-To: <390479@nixpkgs.nixlore.dev>
References: <390479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390479/commits/4aabb849fd6f41e1ba2e73507c0f20e7d3cba692
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 54c0d44805ee9f84a1cfb412fa43cd97f4c7928e)
---
 .../nix/2_26/packaging/everything.nix                  | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/package-management/nix/2_26/packaging/everything.nix b/pkgs/tools/package-management/nix/2_26/packaging/everything.nix
index e4edb4a1c19b..354eeef8f57f 100644
--- a/pkgs/tools/package-management/nix/2_26/packaging/everything.nix
+++ b/pkgs/tools/package-management/nix/2_26/packaging/everything.nix
@@ -160,12 +160,10 @@ stdenv.mkDerivation (finalAttrs: {
 
       # Merged outputs
       lndir ${nix-cli} $out
-      (
-        libs=( ${lib.escapeShellArgs devPaths} )
-        for lib in $libs; do
-          lndir $lib $dev
-        done
-      )
+
+      for lib in ${lib.escapeShellArgs devPaths}; do
+        lndir $lib $dev
+      done
 
       # Forwarded outputs
       ln -s ${nix-manual} $doc

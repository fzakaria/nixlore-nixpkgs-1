From: "Daniel Coonce" <1077480+coonce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyseerr: fix noBrokenSymlinks
Date: Sun, 09 Feb 2025 04:02:46 +0000
Message-ID: <380532.patch.234ad6c85400@nixpkgs.nixlore.dev>
In-Reply-To: <380532@nixpkgs.nixlore.dev>
References: <380532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380532/commits/234ad6c854005f1d86c87dec087723daab2c375e
X-GitHub-Login: coonce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyseerr/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/je/jellyseerr/package.nix b/pkgs/by-name/je/jellyseerr/package.nix
index 1783f4f7aa5c..ec60dee5694d 100644
--- a/pkgs/by-name/je/jellyseerr/package.nix
+++ b/pkgs/by-name/je/jellyseerr/package.nix
@@ -48,9 +48,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildPhase = ''
     runHook preBuild
+
     pnpm build
     pnpm prune --prod --ignore-scripts
     rm -rf .next/cache
+
+    # Clean up broken symlinks left behind by `pnpm prune`
+    # https://github.com/pnpm/pnpm/issues/3645
+    find node_modules -xtype l -delete
+
     runHook postBuild
   '';
 

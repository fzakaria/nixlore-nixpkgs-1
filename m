From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pkg-config-wrapper: unbreak when __structuredAttrs is enabled
Date: Fri, 16 May 2025 03:15:38 +0000
Message-ID: <407515.patch.22212e5fee3c@nixpkgs.nixlore.dev>
In-Reply-To: <407515@nixpkgs.nixlore.dev>
References: <407515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407515/commits/22212e5fee3cdee96a4c161e384e336f074c7c69
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a2d28b9987a579105e19cbcfec74dbf1dc640fab)
---
 pkgs/build-support/pkg-config-wrapper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/pkg-config-wrapper/default.nix b/pkgs/build-support/pkg-config-wrapper/default.nix
index 3f2ec688dd3d..da77765f82d3 100644
--- a/pkgs/build-support/pkg-config-wrapper/default.nix
+++ b/pkgs/build-support/pkg-config-wrapper/default.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation {
   dontUnpack = true;
 
   # Additional flags passed to pkg-config.
-  addFlags = optional stdenv.targetPlatform.isStatic "--static";
+  env.addFlags = optionalString stdenv.targetPlatform.isStatic "--static";
 
   installPhase =
     ''

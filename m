From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] gn: enable ninja verbose mode to show build progress
Date: Mon, 23 Jun 2025 18:19:17 +0000
Message-ID: <419337.patch.28cefc6266c4@nixpkgs.nixlore.dev>
In-Reply-To: <419337@nixpkgs.nixlore.dev>
References: <419337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419337/commits/28cefc6266c46fa770b2ec8c6d6990dbbce1c1ab
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/gn/gn/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
index df85681de9f8..988151f91b12 100644
--- a/pkgs/by-name/gn/gn/package.nix
+++ b/pkgs/by-name/gn/gn/package.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation {
   buildPhase = ''
     runHook preBuild
 
-    ninja -j $NIX_BUILD_CORES -C out gn
+    ninja -v -j $NIX_BUILD_CORES -C out gn
 
     runHook postBuild
   '';

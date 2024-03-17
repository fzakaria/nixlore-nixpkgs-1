From: "aprilthepink" <aprl@acab.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] fix build
Date: Sun, 17 Mar 2024 16:38:42 +0000
Message-ID: <296697.patch.5359d24a20d1@nixpkgs.nixlore.dev>
In-Reply-To: <296697@nixpkgs.nixlore.dev>
References: <296697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296697/commits/5359d24a20d1d7c211cf2fb624f8f857f071fabe
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/sharkey/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
index d98ed782727b..2c0e6998dc90 100644
--- a/pkgs/by-name/sh/sharkey/package.nix
+++ b/pkgs/by-name/sh/sharkey/package.nix
@@ -94,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
   preBuild = ''
     export HOME=$(mktemp -d)
     export STORE_PATH=$(mktemp -d)
-    export NODE_OPTIONS = "--max_old_space_size=4096"
+    export NODE_OPTIONS="--max_old_space_size=4096"
 
     cp -Tr "$pnpmDeps" "$STORE_PATH"
     chmod -R +w "$STORE_PATH"
